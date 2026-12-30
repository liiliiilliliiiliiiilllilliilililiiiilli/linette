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


    final bool isConnecting = ((status == ConnectionStatus.connecting) || (status == ConnectionStatus.autoConnecting));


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


    final String titleText = context.texts.pageHomeAppBar;

    final Color textColor = context.colors.appBarTitleText;

    final Color shadowColor = context.colors.appBarTitleShadow;


    final TextStyle titleStyle = TextStyle (
      fontFamily: context.fonts.fredoka,
      fontWeight: FontWeight.w600,
      fontSize: 25,
      color: textColor
    );


    final TextPainter measure = TextPainter (
      text: TextSpan (
        text: titleText,
        style: titleStyle
      ),
      textDirection: Directionality.of (context),
      textScaler: MediaQuery.textScalerOf (context),
      maxLines: 1
    )..layout();


    final double textWidth = measure.width;


    measure.dispose ();


    final Listenable glowListenable = useMemoized (() {

      return Listenable.merge ([
        animationController,
        intensityController
      ]);

    }, [animationController, intensityController]);


    final Listenable underlineListenable = useMemoized (() {

      return Listenable.merge ([
        loadingController,
        pulseController
      ]);

    }, [loadingController, pulseController]);


    return (

      SizedBox (
        width: textWidth,
        child: Transform.translate (
          offset: const Offset (0, -2.75 / 1.5 + 0.25),
          child: Column (
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder (
                animation: glowListenable,
                child: Text (
                  titleText,
                  style: titleStyle
                ),
                builder: (BuildContext context, Widget? child) {
                  final double transformValue = ((common * (1 - animationController.value) * 2.5 * speed / periodicity) - 0.5);
                  final double intensity = Curves.easeInOut.transform (intensityController.value);
                  final Color lerpedShadow = Color.lerp (
                    textColor,
                    shadowColor,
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
                              textColor,
                              lerpedShadow,
                              textColor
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
                child: SizedBox (
                  height: 2.75,
                  width: double.infinity,
                  child: CustomPaint (
                    isComplex: true,
                    willChange: true,
                    painter: _UnderlinePainter (
                      repaint: underlineListenable,
                      loadingController: loadingController,
                      pulseController: pulseController,
                      baseColor: context.colors.appBarTitleUnderline,
                      pulseColor: context.colors.appBarTitleUnderlinePulse,
                      maxHalfWidth: pulseMaxHalfWidth,
                      minHalfWidth: pulseMinHalfWidth
                    )
                  )
                )
              )
            ]
          )
        )
      )

    );

  }

}



class _UnderlinePainter extends CustomPainter {

  final AnimationController loadingController;
  final AnimationController pulseController;
  final Color baseColor;
  final Color pulseColor;
  final double maxHalfWidth;
  final double minHalfWidth;


  final Paint _basePaint = Paint ();

  final Paint _pulsePaint = Paint ();


  _UnderlinePainter ({
    required Listenable repaint,
    required this.loadingController,
    required this.pulseController,
    required this.baseColor,
    required this.pulseColor,
    required this.maxHalfWidth,
    required this.minHalfWidth
  }) : super (repaint: repaint);


  @override void paint (Canvas canvas, Size size) {

    final Rect rect = (Offset.zero & size);

    final RRect pill = RRect.fromRectAndRadius (rect, const Radius.circular (100));


    _basePaint.color = baseColor;


    canvas.drawRRect (pill, _basePaint);


    final double position = (loadingController.value * (1 + 2 * maxHalfWidth) - maxHalfWidth);

    final double pulse = ((1 - math.cos (pulseController.value * 2 * math.pi)) / 2);

    final double currentHalfWidth = (minHalfWidth + (maxHalfWidth - minHalfWidth) * pulse);

    final double left = (position - currentHalfWidth).clamp(0, 1);
    final double right = (position + currentHalfWidth).clamp(0, 1);


    if (right > left) {

      final LinearGradient gradient = LinearGradient (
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
          pulseColor,
          pulseColor,
          Colors.transparent,
          Colors.transparent
        ]
      );


      _pulsePaint.shader = gradient.createShader (rect);


      canvas.save ();

      canvas.clipRRect (pill);

      canvas.drawRect (rect, _pulsePaint);

      canvas.restore ();

    }

  }


  @override bool shouldRepaint (covariant _UnderlinePainter oldDelegate) {

    return (

      (oldDelegate.loadingController != loadingController) ||
      (oldDelegate.pulseController != pulseController) ||
      (oldDelegate.baseColor != baseColor) ||
      (oldDelegate.pulseColor != pulseColor) ||
      (oldDelegate.maxHalfWidth != maxHalfWidth) ||
      (oldDelegate.minHalfWidth != minHalfWidth)

    );

  }

}