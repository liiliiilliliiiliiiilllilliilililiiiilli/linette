// Home page - App bar - Title

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class TitleComponent extends HookConsumerWidget {

  const TitleComponent ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);


    const double common = 7.5;
    const double speed = 1.25;
    const double periodicity = 1.5;
    const double glowWidth = 0.32;
    const int minLoadingRuns = 1;

    const Duration passDuration = Duration (milliseconds: 900);  // Скорость загрузки (длительность одного полного прохода линии)
    const Duration pulseDuration = Duration (milliseconds: 2100);  // Пульсация ширины (отдельный непрерывный цикл)
    const Duration glowFadeDuration = Duration (milliseconds: 350);  // Плавность затухания и появления перелива
    const double pulseMaxHalfWidth = 0.25;
    const double pulseMinHalfWidth = 0.125;


    final AnimationController animationController = useAnimationController (
      duration: Duration (milliseconds: (common * 4 / speed / periodicity * 1000).round()),
      initialValue: 0.32
    );


    final AnimationController intensityController = useAnimationController (
      duration: glowFadeDuration,
      initialValue: 1
    );


    final AnimationController loadingController = useAnimationController (
      duration: passDuration
    );


    final AnimationController pulseController = useAnimationController (
      duration: pulseDuration
    );


    final ObjectRef <int> completedRuns = useRef (0);
    final bool isConnecting = (status == ConnectionStatus.connecting);


    useEffect (() {

      void onLoadingStatus (AnimationStatus state) {

        if (state != AnimationStatus.completed) {

          return;

        }


        completedRuns.value++;


        if (isConnecting || (completedRuns.value < minLoadingRuns)) {

          loadingController.forward (
            from: 0
          );

        }

      }


      loadingController.addStatusListener (onLoadingStatus);


      if (!animationController.isAnimating) {

        animationController.repeat ();

      }


      if (isConnecting) {

        completedRuns.value = 0;


        if (!loadingController.isAnimating) {

          loadingController.forward (
            from: 0
          );

        }


        if (!pulseController.isAnimating) {

          pulseController.repeat ();

        }


        intensityController.reverse ();

      }

      else {

        pulseController.stop ();

        intensityController.forward ();

      }


      return () {

        loadingController.removeStatusListener (onLoadingStatus);

      };

    }, [isConnecting, animationController, intensityController, loadingController, pulseController]);


    return (

      IntrinsicWidth (
        child: Transform.translate (
          offset: const Offset (0, -2.75 / 1.5 + 0.25),
          child: Column (
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder (
                animation: Listenable.merge ([
                  animationController,
                  intensityController
                ]),
                child: Text (
                  context.texts.pageHomeAppBar,
                  style: TextStyle (
                    fontFamily: context.fonts.fredoka,
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                    color: context.colors.appBarTitleText
                  )
                ),
                builder: (BuildContext context, Widget? child) {
                  final double transformValue = ((common * (1 - animationController.value) * 2.5 * speed / periodicity) - 0.5);
                  final double intensity = Curves.easeInOut.transform (intensityController.value);
                  final Color shadowColor = Color.lerp (
                    context.colors.appBarTitleText,
                    context.colors.appBarTitleShadow,
                    intensity
                  )!;
                  return (
                    ShaderMask (
                      blendMode: BlendMode.srcIn,
                      shaderCallback: (bounds) {
                        return (
                          LinearGradient(
                            begin: const Alignment (1, 0),
                            end: const Alignment (-1, 0),
                            stops: [
                              (transformValue - glowWidth).clamp(0, 1),
                              transformValue.clamp (0, 1),
                              (transformValue + glowWidth).clamp(0, 1)
                            ],
                            colors: [
                              context.colors.appBarTitleText,
                              shadowColor,
                              context.colors.appBarTitleText
                            ]
                          ).createShader(bounds)
                        );
                      },
                      child: child
                    )
                  );
                }
              ),
              Transform.translate (
                offset: const Offset (0, -0.5),
                child: AnimatedBuilder (
                  animation: Listenable.merge ([
                    loadingController,
                    pulseController
                  ]),
                  builder: (BuildContext context, Widget? child) {
                    final double position = (loadingController.value * (1 + 2 * pulseMaxHalfWidth) - pulseMaxHalfWidth);
                    final double pulse = ((1 - math.cos (pulseController.value * 2 * math.pi)) / 2);
                    final double currentHalfWidth = (pulseMinHalfWidth + (pulseMaxHalfWidth - pulseMinHalfWidth) * pulse);
                    final double left = (position - currentHalfWidth).clamp(0, 1);
                    final double right = (position + currentHalfWidth).clamp(0, 1);
                    return SizedBox (
                      height: 2.75,
                      width: double.infinity,
                      child: ClipRRect (
                        borderRadius: BorderRadius.circular (100),
                        child: Stack (
                          fit: StackFit.expand,
                          children: [
                            ColoredBox (
                              color: context.colors.appBarTitleUnderline
                            ),
                            if (right > left) (
                              DecoratedBox (
                                decoration: BoxDecoration (
                                  gradient: LinearGradient (
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    stops: [
                                      0,
                                      left,
                                      left,
                                      right,
                                      right,
                                      1
                                    ],
                                    colors: [
                                      Colors.transparent,
                                      Colors.transparent,
                                      context.colors.appBarTitleUnderlinePulse,
                                      context.colors.appBarTitleUnderlinePulse,
                                      Colors.transparent,
                                      Colors.transparent
                                    ]
                                  )
                                )
                              )
                            )
                          ]
                        )
                      )
                    );
                  }
                )
              )
            ]
          )
        )
      )

    );

  }

}