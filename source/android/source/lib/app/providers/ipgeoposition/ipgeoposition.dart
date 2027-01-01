// Ip geoposition state provider

import 'dart:convert';
import 'dart:io';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/ipaddress/ipaddress.dart';



class IpGeoposition {

  final String? country;
  final String? countryCode;
  final String? city;
  final bool? isVpn;
  final bool? isProxy;
  final bool? isTor;
  final bool? isDatacenter;
  final bool? isMobile;


  const IpGeoposition ({
    this.country,
    this.countryCode,
    this.city,
    this.isVpn,
    this.isProxy,
    this.isTor,
    this.isDatacenter,
    this.isMobile
  });


  bool get hasLocation {

    return ((country != null) || (city != null));

  }

}



const List <String> _endpoints = [
  'https://api.ipapi.is/',  // Геопозиция и признаки адреса
  'https://ipwho.is/',  // Только геопозиция
  'https://ipapi.co/json/',
  'https://freeipapi.com/api/json'
];



final FutureProvider <IpGeoposition> ipGeopositionProvider = FutureProvider ((ref) async {

  final String? address = ref.watch(ipAddressProvider (IpAddressScope.public)).valueOrNull;


  if (address == null) {

    return const IpGeoposition ();

  }


  for (final String endpoint in _endpoints) {

    final IpGeoposition? geoposition = await _request (endpoint);


    if ((geoposition != null) && geoposition.hasLocation) {

      return geoposition;

    }

  }


  return const IpGeoposition ();

});



Future <IpGeoposition?> _request (String endpoint) async {

  final HttpClient client = HttpClient()..connectionTimeout = const Duration (seconds: 4);


  try {

    final HttpClientRequest request = await client.getUrl (Uri.parse (endpoint));


    request.headers.set (HttpHeaders.acceptHeader, 'application/json');


    final HttpClientResponse response = await request
      .close ()
      .timeout (const Duration (seconds: 6));


    if (response.statusCode != 200) {

      return null;

    }


    final String body = await response
      .transform (utf8.decoder)
      .join ()
      .timeout (const Duration (seconds: 6));


    final Object? decoded = jsonDecode (body);


    return (decoded is Map)
      ? _parse (decoded)
      : null;

  }

  catch (_) {

    return null;

  }

  finally {

    client.close (force: true);

  }

}



IpGeoposition? _parse (Map <dynamic, dynamic> json) {

  if ((json ['success'] == false) || (json ['error'] == true)) {

    return null;

  }


  final Map <dynamic, dynamic>? location = (json ['location'] is Map)
    ? (json ['location'] as Map <dynamic, dynamic>)
    : null;

  final Map <dynamic, dynamic>? security = (json ['security'] is Map)
    ? (json ['security'] as Map <dynamic, dynamic>)
    : null;


  String? pick (List <String> keys) {

    for (final String key in keys) {

      final Object? direct = json [key];


      if ((direct is String) && direct.trim().isNotEmpty) {

        return direct.trim ();

      }


      final Object? nested = location? [key];


      if ((nested is String) && nested.trim().isNotEmpty) {

        return nested.trim ();

      }

    }


    return null;

  }


  bool? flag (List <String> keys) {

    for (final String key in keys) {

      final Object? direct = json [key];


      if (direct is bool) {

        return direct;

      }


      final Object? nested = security? [key];


      if (nested is bool) {

        return nested;

      }

    }


    return null;

  }


  return (

    IpGeoposition (
      country: pick (['country_name', 'countryName', 'country']),
      countryCode: pick (['country_code', 'countryCode']),
      city: pick (['city', 'cityName']),
      isVpn: flag (['is_vpn', 'vpn']),
      isProxy: flag (['is_proxy', 'proxy']),
      isTor: flag (['is_tor', 'tor']),
      isDatacenter: flag (['is_datacenter', 'datacenter', 'hosting']),
      isMobile: flag (['is_mobile', 'mobile'])
    )

  );

}