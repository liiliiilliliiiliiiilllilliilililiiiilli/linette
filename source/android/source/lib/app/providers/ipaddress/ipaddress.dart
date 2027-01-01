// Ip addresses state provider

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';



enum IpAddressScope {

  local,  // Локальный адрес устройства (Wi-Fi / мобильная сеть)
  vpn,  // Адрес внутри VPN-туннеля
  public  // Внешний адрес (то, что видят удаленные серверы)

}



final FutureProviderFamily <String?, IpAddressScope> ipAddressProvider = FutureProvider.family <String?, IpAddressScope> ((ref, scope) async {

  final bool hasInternet = ref.watch(networkProvider).valueOrNull ?? true;

  final bool isConnected = ref.watch (connectionProvider.select ((s) => (s == ConnectionStatus.connected)));


  switch (scope) {

    case IpAddressScope.local:

      return _readInterfaceAddress (
        vpn: false
      );

    case IpAddressScope.vpn:

      return isConnected
        ? _readInterfaceAddress (
          vpn: true
        )
        : null;

    case IpAddressScope.public:

      return hasInternet
        ? _readPublicAddress ()
        : null;

  }

});



const List <String> _vpnPrefixes = [
  'tun', 'utun', 'ppp', 'tap', 'ipsec'
];

const List <String> _localPriority = [  // Порядок предпочтения интерфейсов (одинаково на iOS и Android)
  'wlan', 'en', 'eth', 'rmnet', 'pdp_ip', 'ccmni', 'ap', 'rndis'
];

const List <String> _publicEndpoints = [
  'https://api.ipify.org',
  'https://ipv4.icanhazip.com',
  'https://checkip.amazonaws.com'
];



Future <String?> _readInterfaceAddress ({required bool vpn}) async {

  const int attempts = 5;

  const Duration retryDelay = Duration (milliseconds: 300);


  for (int attempt = 0; attempt < attempts; attempt++) {  // Интерфейс может появиться не сразу

    final String? address = await _scanInterfaces (vpn: vpn);


    if (address != null) {

      return address;

    }


    await Future<void>.delayed(retryDelay);

  }


  return null;

}



Future <String?> _scanInterfaces ({required bool vpn}) async {

  try {

    final List <NetworkInterface> interfaces = await NetworkInterface.list (
      type: InternetAddressType.IPv4,
      includeLoopback: false,
      includeLinkLocal: false
    );


    String? best;

    int bestScore = (_localPriority.length + 1);


    for (final NetworkInterface interface in interfaces) {

      final String name = interface.name.toLowerCase ();

      final bool isVpn = _vpnPrefixes.any ((prefix) => name.startsWith (prefix));


      if (isVpn != vpn) {

        continue;

      }


      int score = _localPriority.length;


      for (int index = 0; index < _localPriority.length; index++) {

        if (name.startsWith (_localPriority [index])) {

          score = index;


          break;

        }

      }


      if (score >= bestScore) {

        continue;

      }


      for (final InternetAddress address in interface.addresses) {

        if (address.isLoopback) {

          continue;

        }


        best = address.address;

        bestScore = score;


        break;

      }

    }


    return best;

  }

  catch (_) {

    return null;

  }

}



Future <String?> _readPublicAddress () async {

  for (final String endpoint in _publicEndpoints) {

    final String? address = await _requestPublicAddress (endpoint);


    if (address != null) {

      return address;

    }

  }


  return null;

}



Future <String?> _requestPublicAddress (String endpoint) async {

  final HttpClient client = HttpClient()..connectionTimeout = const Duration (seconds: 4);


  try {

    final HttpClientRequest request = await client.getUrl (Uri.parse (endpoint));


    request.headers.set (HttpHeaders.acceptHeader, 'text/plain');


    final HttpClientResponse response = await request.close().timeout(const Duration (seconds: 5));


    if (response.statusCode != 200) {

      return null;

    }


    final String body = await response
      .transform (utf8.decoder)
      .join ()
      .timeout (const Duration (seconds: 5));


    final InternetAddress? parsed = InternetAddress.tryParse (body.trim ());


    return ((parsed != null) && (parsed.type == InternetAddressType.IPv4))
      ? parsed.address
      : null;

  }

  catch (_) {

    return null;

  }

  finally {

    client.close (
      force: true
    );

  }

}