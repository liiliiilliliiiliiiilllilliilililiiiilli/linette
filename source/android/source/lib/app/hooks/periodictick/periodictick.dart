// Periodic tick hook

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



void usePeriodicTick (Duration period, void Function () onTick, {bool isEnabled = true, Object? resetToken}) {

  final AppLifecycleState? lifecycleState = useAppLifecycleState ();


  final ObjectRef <void Function ()> callback = useRef (onTick);

  callback.value = onTick;


  useEffect (() {

    if (!isEnabled || ((lifecycleState != null) && (lifecycleState != AppLifecycleState.resumed))) {

      return null;

    }


    final Timer timer = Timer.periodic (period, (_) {

      callback.value ();

    });


    return () => timer.cancel ();

  }, [period, isEnabled, lifecycleState, resetToken]);

}