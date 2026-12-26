// Home page - Body - Main - Status - Parameters

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'widgets/ipaddress/ipaddress.dart';
import 'widgets/timer/timer.dart';



class Parameters extends HookConsumerWidget {

  final double scale;


  const Parameters ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final bool isConnected = ref.watch (connectionProvider.select ((s) => (s == ConnectionStatus.connected)));


    final ValueNotifier <int> index = useState (0);


    final ObjectRef <Timer?> dwellTimer = useRef (null);

    final ObjectRef <bool> active = useRef (false);


    const Duration fadeDuration = Duration (milliseconds: 300);  // Плавность переходов
    const Duration dwellDuration = Duration (milliseconds: 5000);  // Длительность остановки


    final AnimationController fade = useAnimationController (
      duration: fadeDuration,
      initialValue: 1
    );


    void startDwell () {

      dwellTimer.value?.cancel ();

      dwellTimer.value = Timer (dwellDuration, () {

        fade.reverse ();

      });

    }


    useOnAppLifecycleStateChange ((AppLifecycleState? previous, AppLifecycleState current) {

      if (!active.value) {

        return;

      }


      if (current == AppLifecycleState.resumed) {

        fade.stop ();

        fade.value = 1;

        startDwell ();

      }

      else {

        dwellTimer.value?.cancel ();

        fade.stop ();

      }

    });


    useEffect (() {

      active.value = isConnected;


      if (!isConnected) {

        dwellTimer.value?.cancel ();

        fade.stop ();

        fade.value = 1;


        return null;

      }


      index.value = 0;


      void onStatus (AnimationStatus state) {

        if (state == AnimationStatus.dismissed) {

          index.value = ((index.value + 1) % 2);

          fade.forward ();

        }

        else if (state == AnimationStatus.completed) {

          startDwell ();

        }

      }


      fade.addStatusListener (onStatus);

      fade.value = 1;

      startDwell ();


      return () {

        dwellTimer.value?.cancel ();

        fade.removeStatusListener (onStatus);

      };

    }, [isConnected]);


    final Widget timerChild = TimerComponent (
      scale: scale
    );

    final Widget addressChild = IpAddress (
      scale: scale
    );


    return (

      AnimatedBuilder (
        animation: fade,
        builder: (BuildContext context, Widget? child) {
          final double value = fade.value;
          final double timerOpacity = (index.value == 0)
            ? value
            : 0;
          final double addressOpacity = (index.value == 1)
            ? value
            : 0;
          return (
            Stack (
              alignment: Alignment.center,
              children: [
                Opacity (
                  opacity: timerOpacity,
                  child: timerChild
                ),
                Opacity (
                  opacity: addressOpacity,
                  child: addressChild
                )
              ]
            )
          );
        }
      )

    );

  }

}