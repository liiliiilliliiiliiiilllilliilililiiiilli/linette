// Link properties state provider

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';



class LinkProperties {

  final String? interfaceName;
  final int? ipv4PrefixLength;
  final String? subnetMask;
  final String? gatewayIPv4;
  final String? gatewayIPv6;
  final List <String> dnsServers;
  final bool? privateDnsActive;
  final String? privateDnsServerName;
  final int? mtu;
  final String? proxyHost;
  final int? proxyPort;


  const LinkProperties ({
    this.interfaceName,
    this.ipv4PrefixLength,
    this.subnetMask,
    this.gatewayIPv4,
    this.gatewayIPv6,
    this.dnsServers = const [],
    this.privateDnsActive,
    this.privateDnsServerName,
    this.mtu,
    this.proxyHost,
    this.proxyPort
  });

}



const MethodChannel _channel = MethodChannel ('linette/network');



final FutureProviderFamily <LinkProperties, String?> linkPropertiesProvider = FutureProvider.family ((ref, interfaceName) async {

  ref.watch (networkProvider);
  ref.watch (connectionProvider);


  final bool hasInternet = ref.watch(networkProvider).valueOrNull ?? true;


  if (!Platform.isAndroid || !hasInternet) {

    return const LinkProperties ();

  }


  const int attempts = 3;

  const Duration retryDelay = Duration (milliseconds: 300);


  for (int attempt = 0; attempt < attempts; attempt++) {

    final LinkProperties properties = await _read (interfaceName);


    if (properties.interfaceName != null) {

      return properties;

    }


    await Future<void>.delayed(retryDelay);

  }


  return _read (interfaceName);

});



Future <LinkProperties> _read (String? interfaceName) async {

  try {

    final Object? raw = await _channel.invokeMethod(
      'getLinkProperties',
      {
        'interfaceName': interfaceName
      }
    ).timeout(const Duration (seconds: 5));


    if (raw is! Map) {

      return const LinkProperties ();

    }


    String? string (Object? value) {

      return (value is String && value.isNotEmpty)
        ? value
        : null;

    }


    int? number (Object? value) {

      return (value is int)
        ? value
        : null;

    }


    return (

      LinkProperties (
        interfaceName: string (raw ['interfaceName']),
        ipv4PrefixLength: number (raw ['ipv4PrefixLength']),
        subnetMask: string (raw ['subnetMask']),
        gatewayIPv4: string (raw ['gatewayIPv4']),
        gatewayIPv6: string (raw ['gatewayIPv6']),
        dnsServers: (raw ['dnsServers'] as List <Object?>?)?.whereType<String>().toList() ?? const [],
        privateDnsActive: raw ['privateDnsActive'] as bool?,
        privateDnsServerName: string (raw ['privateDnsServerName']),
        mtu: number (raw ['mtu']),
        proxyHost: string (raw ['proxyHost']),
        proxyPort: number (raw ['proxyPort'])
      )

    );

  }

  catch (_) {

    return const LinkProperties ();

  }

}