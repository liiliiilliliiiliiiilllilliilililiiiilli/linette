// Telephony info state provider

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/network/network.dart';



const Set <int> _secondGeneration = {1, 2, 4, 7, 11, 16};  // GPRS, EDGE, CDMA, 1xRTT, IDEN, GSM

const Set <int> _thirdGeneration = {3, 5, 6, 8, 9, 10, 12, 14, 15, 17};  // UMTS, EVDO, HSPA, EHRPD, TD-SCDMA



class TelephonyInfo {

  final bool permissionGranted;
  final bool simPresent;
  final String? carrierName;
  final int? networkType;
  final int? overrideNetworkType;


  const TelephonyInfo ({
    this.permissionGranted = false,
    this.simPresent = false,
    this.carrierName,
    this.networkType,
    this.overrideNetworkType
  });


  String? get generation {

    final int? override = overrideNetworkType;


    if ((override != null) && (override >= 3)) {  // NR NSA / mmWave / NR Advanced

      return '5G';

    }


    if (override == 2) {  // LTE Advanced Pro

      return '4G+';

    }


    final int? type = networkType;


    if (type == null) {

      return null;

    }


    if (type == 20) {  // NR

      return '5G';

    }


    if ((type == 13) || (type == 19)) {  // LTE / LTE CA

      return '4G';

    }


    if (_thirdGeneration.contains (type)) {

      return '3G';

    }


    if (_secondGeneration.contains (type)) {

      return '2G';

    }


    return null;

  }

}



const MethodChannel _channel = MethodChannel ('linette/network');



final FutureProvider <TelephonyInfo> telephonyInfoProvider = FutureProvider ((ref) async {

  ref.watch (networkProvider);


  if (!Platform.isAndroid) {

    return const TelephonyInfo ();

  }


  const int attempts = 3;

  const Duration retryDelay = Duration (milliseconds: 400);


  for (int attempt = 0; attempt < attempts; attempt++) {

    final TelephonyInfo info = await _read ();


    if (!info.simPresent || (info.carrierName != null)) {

      return info;

    }


    await Future<void>.delayed(retryDelay);

  }


  return _read ();

});



Future <TelephonyInfo> _read () async {

  try {

    final Object? raw = await _channel.invokeMethod ('getTelephonyInfo');


    if (raw is! Map) {

      return const TelephonyInfo ();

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

      TelephonyInfo (
        permissionGranted: (raw ['phonePermissionGranted'] as bool?) ?? false,
        simPresent: (raw ['simPresent'] as bool?) ?? false,
        carrierName: string (raw ['carrierName']),
        networkType: number (raw ['networkType']),
        overrideNetworkType: number (raw ['overrideNetworkType'])
      )

    );

  }

  catch (_) {

    return const TelephonyInfo ();

  }

}



Future <bool> requestPhonePermission () async {

  if (!Platform.isAndroid) {

    return false;

  }


  try {

    return (await _channel.invokeMethod ('requestPhonePermission')) == true;

  }

  catch (_) {

    return false;

  }

}