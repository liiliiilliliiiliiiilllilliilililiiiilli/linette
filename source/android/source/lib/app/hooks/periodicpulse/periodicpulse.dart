// Periodic pulse hook

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



void usePeriodicPulse (AnimationController controller, {required Duration initialDelay, required Duration gap, bool isEnabled = true}) {

  final AppLifecycleState? lifecycleState = useAppLifecycleState ();


  useEffect (() {

    if (!isEnabled || ((lifecycleState != null) && (lifecycleState != AppLifecycleState.resumed))) {

      controller.value = 0;


      return null;

    }


    bool isCancelled = false;


    controller.value = 0;


    () async {

      try {

        await Future.delayed (initialDelay);


        while (!isCancelled) {

          await controller.forward ();


          if (isCancelled) {

            return;

          }


          await controller.reverse ();


          if (isCancelled) {

            return;

          }


          await Future.delayed (gap);

        }

      }

      catch (_) {}

    } ();


    return () {

      isCancelled = true;

    };

  }, [controller, initialDelay, gap, isEnabled, lifecycleState]);

}