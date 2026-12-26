// Home page - Body - Background - Waves

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



class Waves extends HookWidget {

  final Color color;
  final Color backgroundColor;
  final double speed;
  final int count;
  final double strokeWidth;
  final double blurSigma;
  final double intensity;
  final double topDarkness;
  final double topDarknessHeight;
  final GlobalKey? anchorKey;
  final GlobalKey? surfaceKey;


  const Waves ({
    super.key,
    required this.color,
    required this.backgroundColor,
    this.speed = 0.33,
    this.count = 3,
    this.strokeWidth = 275,
    this.blurSigma = 200,
    this.intensity = 0.5,
    this.topDarkness = 0.8,
    this.topDarknessHeight = 0.375,
    this.anchorKey,
    this.surfaceKey
  });


  @override Widget build (BuildContext context) {

    final TickerProvider vsync = useSingleTickerProvider ();

    final ValueNotifier <double> timeNotifier = useValueNotifier (0);


    useEffect (() {

      final Ticker ticker = vsync.createTicker ((elapsed) {

        timeNotifier.value = (elapsed.inMilliseconds / 1000);

      });

      ticker.start ();


      return ticker.dispose;

    }, [vsync]);


    return (

      Stack (
        fit: StackFit.expand,
        children: [
          RepaintBoundary (
            child: CustomPaint (
              size: Size.infinite,
              isComplex: true,
              willChange: true,
              painter: _WavesPainter (
                timeNotifier: timeNotifier,
                color: color,
                speed: speed,
                count: count,
                strokeWidth: strokeWidth,
                blurSigma: blurSigma,
                intensity: intensity,
                anchorKey: anchorKey,
                surfaceKey: surfaceKey
              )
            )
          ),
          if (topDarkness > 0) (  // Затемнение сверху
            Positioned.fill (
              child: IgnorePointer (
                child: Container (
                  decoration: BoxDecoration (
                    gradient: LinearGradient (
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [
                        0,
                        topDarknessHeight * 0.5,
                        topDarknessHeight
                      ],
                      colors: [
                        backgroundColor.withValues (
                          alpha: topDarkness
                        ),
                        backgroundColor.withValues (
                          alpha: topDarkness * 0.6
                        ),
                        backgroundColor.withValues (
                          alpha: 0
                        )
                      ]
                    )
                  )
                )
              )
            )
          )
        ]
      )

    );

  }

}



class _WavesPainter extends CustomPainter {

  final ValueNotifier <double> timeNotifier;
  final Color color;
  final double speed;
  final int count;
  final double strokeWidth;
  final double blurSigma;
  final double intensity;
  final GlobalKey? anchorKey;
  final GlobalKey? surfaceKey;


  _WavesPainter ({
    required this.timeNotifier,
    required this.color,
    required this.speed,
    required this.count,
    required this.strokeWidth,
    required this.blurSigma,
    required this.intensity,
    required this.anchorKey,
    required this.surfaceKey
  }) : super (repaint: timeNotifier);


  Offset _resolveCenter (Size size) {

    final RenderObject? anchorObject = anchorKey?.currentContext?.findRenderObject ();
    final RenderObject? surfaceObject = surfaceKey?.currentContext?.findRenderObject ();


    if ((anchorObject is RenderBox) && (surfaceObject is RenderBox)) {

      if (anchorObject.attached && surfaceObject.attached && anchorObject.hasSize && surfaceObject.hasSize) {

        final Offset global = anchorObject.localToGlobal (anchorObject.size.center (Offset.zero));


        return surfaceObject.globalToLocal (global);

      }

    }


    return size.center (Offset.zero);

  }


  @override void paint (Canvas canvas, Size size) {

    if (size.isEmpty) {

      return;

    }


    final Offset center = _resolveCenter (size);


    final List <Offset> corners = [
      Offset.zero,
      Offset (size.width, 0),
      Offset (0, size.height),
      Offset (size.width, size.height)
    ];


    double farthest = 0;


    for (final Offset corner in corners) {

      farthest = math.max (farthest, (corner - center).distance);

    }


    final double maxRadius = (farthest + strokeWidth + blurSigma * 2);

    final double time = timeNotifier.value * speed;


    final Paint paint = Paint ()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..maskFilter = MaskFilter.blur (BlurStyle.normal, blurSigma);


    for (int index = 0; index < count; index++) {

      final double phase = ((time + index / count) % 1);

      final double alpha = (math.sin (math.pi * phase) * intensity);


      if (alpha <= 0.003) {

        continue;

      }


      paint.color = color.withValues (
        alpha: alpha
      );


      canvas.drawCircle (center, (phase * maxRadius), paint);

    }

  }


  @override bool shouldRepaint (covariant _WavesPainter oldDelegate) {

    return (

      (oldDelegate.timeNotifier != timeNotifier) ||
      (oldDelegate.color != color) ||
      (oldDelegate.speed != speed) ||
      (oldDelegate.count != count) ||
      (oldDelegate.strokeWidth != strokeWidth) ||
      (oldDelegate.blurSigma != blurSigma) ||
      (oldDelegate.intensity != intensity) ||
      (oldDelegate.anchorKey != anchorKey) ||
      (oldDelegate.surfaceKey != surfaceKey)

    );

  }

}