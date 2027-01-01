// Wi-Fi info state provider

import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';



class WifiInfo {

  final bool permissionGranted;
  final bool locationEnabled;
  final String? ssid;
  final String? bssid;
  final int? frequency;
  final int? rssi;
  final int? linkSpeed;


  const WifiInfo ({
    this.permissionGranted = false,
    this.locationEnabled = false,
    this.ssid,
    this.bssid,
    this.frequency,
    this.rssi,
    this.linkSpeed
  });


  int? get channel {

    final int? value = frequency;


    if (value == null) {

      return null;

    }


    if (value == 2484) {

      return 14;

    }

    if ((value >= 2412) && (value <= 2472)) {

      return ((value - 2407) ~/ 5);

    }

    if ((value >= 5170) && (value <= 5885)) {

      return ((value - 5000) ~/ 5);

    }

    if (value == 5935) {

      return 2;

    }

    if ((value >= 5955) && (value <= 7115)) {

      return ((value - 5950) ~/ 5);

    }


    return null;

  }


  String? get band {

    final int? value = frequency;


    if (value == null) {

      return null;

    }


    if (value >= 5925) {

      return '6';

    }

    if (value >= 4900) {

      return '5';

    }


    return '2.4';

  }

}



const MethodChannel _channel = MethodChannel ('linette/network');



final FutureProvider <WifiInfo> wifiInfoProvider = FutureProvider ((ref) async {

  final List <ConnectivityResult> connectivity = ref.watch(connectivityProvider).valueOrNull ?? const [];

  ref.watch (connectionProvider);


  if (!Platform.isAndroid || !connectivity.contains (ConnectivityResult.wifi)) {

    return const WifiInfo ();

  }


  const int attempts = 3;

  const Duration retryDelay = Duration (milliseconds: 400);


  for (int attempt = 0; attempt < attempts; attempt++) {

    final WifiInfo info = await _read ();


    if (!info.permissionGranted || !info.locationEnabled || (info.ssid != null)) {

      return info;

    }


    await Future<void>.delayed(retryDelay);

  }


  return _read ();

});



Future <WifiInfo> _read () async {

  try {

    final Object? raw = await _channel.invokeMethod ('getWifiInfo');


    if (raw is! Map) {

      return const WifiInfo ();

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

      WifiInfo (
        permissionGranted: (raw ['permissionGranted'] as bool?) ?? false,
        locationEnabled: (raw ['locationEnabled'] as bool?) ?? false,
        ssid: string (raw ['ssid']),
        bssid: string (raw ['bssid']),
        frequency: number (raw ['frequency']),
        rssi: number (raw ['rssi']),
        linkSpeed: number (raw ['linkSpeed'])
      )

    );

  }

  catch (_) {

    return const WifiInfo ();

  }

}



Future <bool> requestWifiPermission () async {

  if (!Platform.isAndroid) {

    return false;

  }


  try {

    return (await _channel.invokeMethod ('requestWifiPermission')) == true;

  }

  catch (_) {

    return false;

  }

}



Future <void> openLocationSettings () async {

  if (!Platform.isAndroid) {

    return;

  }


  try {

    await _channel.invokeMethod ('openLocationSettings');

  }

  catch (_) {

    return;

  }

}