// Home page - Body - Main - Status - Parameters

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'widgets/ipaddress/ipaddress.dart';
import 'widgets/timer/timer.dart';



class Parameters extends HookConsumerWidget {

  final double scale;


  const Parameters ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);

    final bool hasInternet = ref.watch(networkProvider).valueOrNull ?? true;


    final bool isConnected = (status == ConnectionStatus.connected);

    final bool showNoConnection = ((status == ConnectionStatus.disconnected) && !hasInternet);

    final bool isVisible = (isConnected || showNoConnection);


    final ValueNotifier <int> index = useState (0);

    final ValueNotifier <bool> noConnectionShown = useState (showNoConnection);


    final ObjectRef <Timer?> dwellTimer = useRef (null);

    final ObjectRef <bool> active = useRef (false);

    final ObjectRef <bool> wasVisible = useRef (isVisible);

    final ObjectRef <bool> connectedRef = useRef (isConnected);

    final ObjectRef <bool> noConnectionRef = useRef (showNoConnection);


    active.value = isConnected;

    connectedRef.value = isConnected;

    noConnectionRef.value = showNoConnection;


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

      void onStatus (AnimationStatus state) {

        if (state == AnimationStatus.dismissed) {

          if (noConnectionShown.value != noConnectionRef.value) {

            noConnectionShown.value = noConnectionRef.value;


            if (!noConnectionRef.value) {

              index.value = 0;

            }

          }

          else if (connectedRef.value && !noConnectionRef.value) {

            index.value = ((index.value + 1) % 2);

          }


          fade.forward ();

        }

        else if (state == AnimationStatus.completed) {

          if (connectedRef.value && !noConnectionRef.value) {

            startDwell ();

          }

        }

      }


      fade.addStatusListener (onStatus);


      return () {

        fade.removeStatusListener (onStatus);

      };

    }, [fade]);


    useEffect (() {

      if (!isVisible) {

        dwellTimer.value?.cancel ();

        fade.stop ();

        fade.value = 1;

        wasVisible.value = false;


        return null;

      }


      if (!wasVisible.value) {

        noConnectionShown.value = showNoConnection;

        index.value = 0;

        fade.stop ();

        fade.value = 1;


        if (isConnected && !showNoConnection) {

          startDwell ();

        }


        wasVisible.value = true;


        return null;

      }


      wasVisible.value = true;


      if (noConnectionShown.value != showNoConnection) {

        dwellTimer.value?.cancel ();

        fade.reverse ();

      }

      else if (isConnected && !showNoConnection) {

        index.value = 0;

        fade.stop ();

        fade.value = 1;

        startDwell ();

      }


      return null;

    }, [isVisible, showNoConnection, isConnected]);


    useEffect (() {

      return () {

        dwellTimer.value?.cancel ();

      };

    }, []);


    final Widget timerChild = TimerComponent (
      scale: scale
    );

    final Widget addressChild = IpAddress (
      scale: scale
    );

    final Widget noConnectionChild = Text (
      context.texts.pageHomeBodyTopParametersNoConnection,
      style: TextStyle (
        fontFamily: context.fonts.archivo,
        fontWeight: FontWeight.w600,
        fontSize: 18.5 * scale,
        height: 1,
        color: context.colors.statusParameters
      )
    );


    final Listenable listenable = useMemoized (() {

      return Listenable.merge ([
        fade,
        index,
        noConnectionShown
      ]);

    }, [fade, index, noConnectionShown]);


    return (

      AnimatedBuilder (
        animation: listenable,
        builder: (BuildContext context, Widget? child) {
          final bool isNoConnection = noConnectionShown.value;
          final double value = fade.value;
          final double timerOpacity = (!isNoConnection && (index.value == 0))
            ? value
            : 0;
          final double addressOpacity = (!isNoConnection && (index.value == 1))
            ? value
            : 0;
          final double noConnectionOpacity = isNoConnection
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
                ),
                Opacity (
                  opacity: noConnectionOpacity,
                  child: noConnectionChild
                )
              ]
            )
          );
        }
      )

    );

  }

}