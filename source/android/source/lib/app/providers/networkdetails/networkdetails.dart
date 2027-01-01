// Network details state provider

import 'dart:io';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';



class NetworkDetails {

  final String? localInterfaceName;
  final String? localIPv4;
  final String? localIPv6;
  final String? vpnInterfaceName;
  final String? vpnIPv4;


  const NetworkDetails ({
    this.localInterfaceName,
    this.localIPv4,
    this.localIPv6,
    this.vpnInterfaceName,
    this.vpnIPv4
  });

}



final FutureProvider <NetworkDetails> networkDetailsProvider = FutureProvider ((ref) async {

  ref.watch (networkProvider);
  ref.watch (connectionProvider.select ((s) => (s == ConnectionStatus.connected)));


  const int attempts = 5;

  const Duration retryDelay = Duration (milliseconds: 300);


  for (int attempt = 0; attempt < attempts; attempt++) {

    final NetworkDetails details = await _scan ();


    if ((details.localIPv4 != null) || (details.localIPv6 != null)) {

      return details;

    }


    await Future<void>.delayed(retryDelay);

  }


  return _scan ();

});



const List <String> _vpnPrefixes = [
  'tun', 'utun', 'ppp', 'tap', 'ipsec'
];

const List <String> _localPriority = [
  'wlan', 'en', 'eth', 'rmnet', 'pdp_ip', 'ccmni', 'ap', 'rndis'
];



Future <NetworkDetails> _scan () async {

  try {

    final List <NetworkInterface> interfaces = await NetworkInterface.list (
      includeLoopback: false,
      includeLinkLocal: false
    );


    String? localName;
    String? localV4;
    String? localV6;
    String? vpnName;
    String? vpnV4;

    int localScore = (_localPriority.length + 1);
    int vpnScore = (_localPriority.length + 1);


    for (final NetworkInterface interface in interfaces) {

      final String name = interface.name.toLowerCase ();

      final bool isVpn = _vpnPrefixes.any ((prefix) => name.startsWith (prefix));


      String? v4;
      String? v6;


      for (final InternetAddress address in interface.addresses) {

        if (address.isLoopback || address.isLinkLocal) {

          continue;

        }


        if ((address.type == InternetAddressType.IPv4) && (v4 == null)) {

          v4 = address.address;

        }


        if ((address.type == InternetAddressType.IPv6) && (v6 == null)) {

          v6 = address.address;

        }

      }


      if ((v4 == null) && (v6 == null)) {

        continue;

      }


      int score = _localPriority.length;


      for (int index = 0; index < _localPriority.length; index++) {

        if (name.startsWith (_localPriority [index])) {

          score = index;


          break;

        }

      }


      if (isVpn) {

        if (score < vpnScore) {

          vpnScore = score;

          vpnName = interface.name;

          vpnV4 = v4;

        }

      }

      else {

        if (score < localScore) {

          localScore = score;

          localName = interface.name;

          localV4 = v4;

          localV6 = v6;

        }

      }

    }


    return (

      NetworkDetails (
        localInterfaceName: localName,
        localIPv4: localV4,
        localIPv6: localV6,
        vpnInterfaceName: vpnName,
        vpnIPv4: vpnV4
      )

    );

  }

  catch (_) {

    return const NetworkDetails ();

  }

}