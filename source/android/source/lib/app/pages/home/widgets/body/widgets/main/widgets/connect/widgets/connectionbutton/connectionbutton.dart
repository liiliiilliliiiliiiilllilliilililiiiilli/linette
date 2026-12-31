// Home page - Body - Main - Connect - Connection button

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/windows/noconnection/noconnection.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class ConnectionButton extends HookConsumerWidget {

  const ConnectionButton ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);

    final ConnectionNotifier connectionNotifier = ref.read (connectionProvider.notifier);

    final GlobalKey anchorKey = ref.read (connectionAnchorKeyProvider);


    final ValueNotifier <bool> isPressed = useState (false);


    final bool isConnecting = ((status == ConnectionStatus.connecting) || (status == ConnectionStatus.autoConnecting));


    const Duration wavePeriod = Duration (milliseconds: 1010);  // Ритм волн: 1 / (speed * count) = 1 / (0.33 * 3)
    const int minBlinks = 1;  // Минимум полных миганий
    const double maxDarkness = 0.5;  // Насколько темнеет кнопка на пике


    final AnimationController blinkController = useAnimationController (
      duration: wavePeriod,
      initialValue: 0
    );


    final ObjectRef <int> completedBlinks = useRef (0);


    useEffect (() {

      void onBlinkStatus (AnimationStatus state) {

        if (state != AnimationStatus.completed) {

          return;

        }


        completedBlinks.value++;


        if (isConnecting || (completedBlinks.value < minBlinks)) {

          blinkController.forward (
            from: 0
          );

        }

      }


      blinkController.addStatusListener (onBlinkStatus);


      if (isConnecting) {

        completedBlinks.value = 0;


        if (!blinkController.isAnimating) {

          blinkController.forward (
            from: 0
          );

        }

      }


      return () {

        blinkController.removeStatusListener (onBlinkStatus);

      };

    }, [isConnecting, blinkController]);


    Future <void> onPress () async {

      if (status == ConnectionStatus.disconnected) {

        final bool hasInternet = ref.read(networkProvider).valueOrNull ?? true;


        if (!hasInternet) {

          final ProviderContainer container = ProviderScope.containerOf (context);


          context.methods.openWindow (
            context,
            container,
            window: const NoConnectionWindow ()
          );


          return;

        }

      }


      connectionNotifier.toggle ();

    }


    final Offset offset;
    final double blurRadius;
    final double spreadRadius;


    switch (isPressed.value) {

      case true:

        offset = const Offset (0, 5 * 0.825);
        blurRadius = 8 * 0.825;
        spreadRadius = 2.5 * 0.825;

        break;

      case false:

        offset = const Offset (0, 5);
        blurRadius = 8;
        spreadRadius = 2.5;

        break;

    }


    return (

      Stack (
        alignment: Alignment.center,
        children: [
          Center (
            child: PresserAnimator (
              isPressed: isPressed,
              child: Opacity (
                opacity: 0.9,
                child: SizedBox (
                  key: anchorKey,
                  width: 225,
                  height: 225,
                  child: Stack (
                    clipBehavior: Clip.none,
                    children: [
                      RepaintBoundary (
                        child: AnimatedContainer (
                          key: ValueKey (context.colors),
                          duration: const Duration (
                            milliseconds: 80
                          ),
                          decoration: BoxDecoration (
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow (
                                blurRadius: blurRadius,
                                spreadRadius: spreadRadius,
                                offset: offset,
                                color: context.colors.buttonConnectShadow
                              )
                            ]
                          )
                        )
                      ),
                      RepaintBoundary (
                        child: AnimatedContainer (
                          duration: const Duration (
                            milliseconds: 80
                          ),
                          decoration: const BoxDecoration (
                            shape: BoxShape.circle
                          ),
                          child: ClipOval (
                            child: Container (
                              padding: const EdgeInsets.all (32),
                              decoration: BoxDecoration (
                                shape: BoxShape.circle,
                                border: Border.all (
                                  width: 4,
                                  color: context.colors.buttonConnectBorder
                                ),
                                color: context.colors.buttonConnectBack
                              ),
                              child: Padding (
                                padding: const EdgeInsets.all (1.75),
                                child: SvgPicture.asset (
                                  context.icons.buttonConnect,
                                  width: 256,
                                  height: 256,
                                  colorFilter: ColorFilter.mode (
                                    context.colors.buttonConnectIcon,
                                    BlendMode.srcIn
                                  )
                                )
                              )
                            )
                          )
                        )
                      ),
                      Positioned.fill (
                        child: IgnorePointer (
                          child: AnimatedBuilder (
                            animation: blinkController,
                            child: DecoratedBox (
                              decoration: BoxDecoration (
                                shape: BoxShape.circle,
                                color: context.colors.buttonConnectOverlay
                              )
                            ),
                            builder: (BuildContext context, Widget? child) {
                              final double darkness = (math.sin (math.pi * blinkController.value) * maxDarkness);
                              return (
                                Opacity (
                                  opacity: darkness,
                                  child: child
                                )
                              );
                            }
                          )
                        )
                      )
                    ]
                  )
                )
              )
            )
          ),
          Center (
            child: ClipOval (
              child: Presser (
                onPress: onPress,
                isPressed: isPressed,
                child: const SizedBox (
                  width: 225 + 16,
                  height: 225 + 16
                )
              )
            )
          )
        ]
      )

    );

  }

}