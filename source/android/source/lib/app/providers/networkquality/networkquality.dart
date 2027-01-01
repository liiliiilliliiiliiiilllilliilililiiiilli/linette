// Network quality state provider

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';



class NetworkQuality {

  final double? pingMs;
  final double? packetLoss;
  final bool isApproximate;
  final String? host;


  const NetworkQuality ({
    this.pingMs,
    this.packetLoss,
    this.isApproximate = false,
    this.host
  });


  String? get pingValue {

    final double? value = pingMs;


    if (value == null) {

      return null;

    }


    final String rounded = value.round().toString();


    return isApproximate
      ? '~$rounded'
      : rounded;

  }


  String? get packetLossValue {

    final double? value = packetLoss;


    if (value == null) {

      return null;

    }


    final String rounded = value.round().toString();


    return isApproximate
      ? '~$rounded'
      : rounded;

  }

}



const MethodChannel _channel = MethodChannel ('linette/network');

const List <String> _hosts = [
  '8.8.8.8', '1.1.1.1', '9.9.9.9'
];



final FutureProvider <NetworkQuality> networkQualityProvider = FutureProvider ((ref) async {

  final bool hasInternet = ref.watch(networkProvider).valueOrNull ?? true;

  ref.watch (connectionProvider);


  if (!hasInternet) {

    return const NetworkQuality ();

  }


  final NetworkQuality measured = await _readNative ();


  if ((measured.pingMs != null) || (measured.packetLoss != null)) {

    return measured;

  }


  return _tcpProbe ();

});



Future <NetworkQuality> _readNative () async {

  if (!Platform.isAndroid) {

    return const NetworkQuality ();

  }


  for (int attempt = 0; attempt < 3; attempt++) {

    try {

      final Object? raw = await _channel.invokeMethod(
        'getNetworkQuality',
        {
          'hosts': _hosts,
          'count': 4,
          'timeout': 1
        }
      ).timeout(const Duration (seconds: 20));


      if (raw is! Map) {

        return const NetworkQuality ();

      }


      if (raw ['busy'] == true) {

        await Future<void>.delayed(const Duration (seconds: 2));


        continue;

      }


      return (

        NetworkQuality (
          pingMs: (raw ['pingMs'] as num?)?.toDouble (),
          packetLoss: (raw ['packetLoss'] as num?)?.toDouble (),
          host: raw ['host'] as String?,
          isApproximate: false
        )

      );

    }

    catch (_) {

      return const NetworkQuality ();

    }

  }


  return const NetworkQuality ();

}



Future <NetworkQuality> _tcpProbe () async {

  const int attempts = 5;

  const Duration timeout = Duration (seconds: 2);


  for (final String host in _hosts) {

    final List <int> times = [];

    int failures = 0;


    for (int attempt = 0; attempt < attempts; attempt++) {

      final Stopwatch stopwatch = Stopwatch()..start();


      try {

        final Socket socket = await Socket.connect (host, 53, timeout: timeout);


        stopwatch.stop ();

        times.add (stopwatch.elapsedMilliseconds);

        socket.destroy ();

      }

      catch (_) {

        stopwatch.stop ();

        failures++;

      }


      await Future<void>.delayed(const Duration (milliseconds: 120));

    }


    if (times.isEmpty) {

      continue;

    }


    final double average = (times.reduce ((a, b) => (a + b)) / times.length);


    return (

      NetworkQuality (
        pingMs: average,
        packetLoss: (100 * failures / attempts),
        host: host,
        isApproximate: true
      )

    );

  }


  return const NetworkQuality (
    packetLoss: 100,
    isApproximate: true
  );

}