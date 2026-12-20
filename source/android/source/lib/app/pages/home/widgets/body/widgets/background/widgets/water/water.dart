// Home page - Body - Background - Water

import 'dart:typed_data';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



class Water extends HookWidget {

  final double scale;
  final double speed;
  final double sharpness;
  final double blurSigma;
  final int resolution;
  final double topDarkness;
  final double topDarknessHeight;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;


  const Water ({
    super.key,
    required this.scale,
    required this.speed,
    required this.sharpness,
    required this.blurSigma,
    required this.resolution,
    required this.topDarkness,
    required this.topDarknessHeight,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor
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

      Container (
        color: backgroundColor,
        child: Stack (
          children: [
            RepaintBoundary (
              child: ImageFiltered (
                imageFilter: ImageFilter.blur (
                  sigmaX: blurSigma,
                  sigmaY: blurSigma
                ),
                child: CustomPaint (
                  size: Size.infinite,
                  painter: _WaterPainter (
                    timeNotifier: timeNotifier,
                    scale: scale,
                    speed: speed,
                    sharpness: sharpness,
                    resolution: resolution,
                    primaryColor: primaryColor,
                    secondaryColor: secondaryColor
                  )
                )
              )
            ),
            if (topDarkness > 0) (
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
                            alpha: (topDarkness * 0.6)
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
      )

    );

  }

}



class _Swell {

  final double dx;
  final double dy;
  final double frequency;
  final double speed;
  final double amplitude;
  final double rotSpeed;


  _Swell (double x, double y, this.frequency, this.speed, this.amplitude, this.rotSpeed)
    : dx = (x / math.sqrt (x * x + y * y)),
      dy = (y / math.sqrt (x * x + y * y));

}



class _WaterPainter extends CustomPainter {

  final ValueNotifier <double> timeNotifier;
  final double scale;
  final double speed;
  final double sharpness;
  final int resolution;
  final Color primaryColor;
  final Color secondaryColor;


  static final List <_Swell> _swells = [
    _Swell (1.00, 0.32, 2.1, 0.90, 1.00, 0.07),
    _Swell (-0.38, 1.00, 2.7, -0.72, 0.85, -0.11),
    _Swell (0.82, -0.66, 3.9, 1.24, 0.55, 0.13),
    _Swell (-0.92, -0.28, 5.4, -1.05, 0.35, -0.09)
  ];


  static final double _amplitudeSum = _swells.fold (0, (sum, swell) => (sum + swell.amplitude));


  late final List <Color> _palette = List.generate (256, (index) {

    final double t = (index / 255);
    final double sharpT = math.pow(t, sharpness).toDouble();


    return Color.lerp (secondaryColor, primaryColor, sharpT)!;

  });


  _WaterPainter ({
    required this.timeNotifier,
    required this.scale,
    required this.speed,
    required this.sharpness,
    required this.resolution,
    required this.primaryColor,
    required this.secondaryColor
  }) : super (repaint: timeNotifier);


  @override void paint (Canvas canvas, Size size) {

    if (size.isEmpty) {

      return;

    }


    final double time = (timeNotifier.value * speed);

    final double cellWidth = (size.width / resolution);
    final double cellHeight = (size.height / resolution);

    final double aspect = (size.height / size.width);

    final double stepX = scale;
    final double stepY = (scale * aspect);

    final int count = _swells.length;


    final Float64List nxValues = Float64List (resolution);
    final Float64List nyValues = Float64List (resolution);


    for (int i = 0; i < resolution; i++) {

      nxValues [i] = (i * stepX);
      nyValues [i] = (i * stepY);

    }


    final Float64List rdxValues = Float64List (count);
    final Float64List rdyValues = Float64List (count);
    final Float64List phaseValues = Float64List (count);
    final Float64List freqValues = Float64List (count);
    final Float64List ampValues = Float64List (count);


    for (int index = 0; index < count; index++) {

      final _Swell swell = _swells [index];

      final double angle = (time * swell.rotSpeed);

      final double cosA = math.cos (angle);
      final double sinA = math.sin (angle);


      rdxValues [index] = (swell.dx * cosA - swell.dy * sinA);
      rdyValues [index] = (swell.dx * sinA + swell.dy * cosA);

      phaseValues [index] = (time * swell.speed);
      freqValues [index] = swell.frequency;
      ampValues [index] = swell.amplitude;

    }


    final Paint paint = Paint ()..style = PaintingStyle.fill;


    for (int y = 0; y < resolution; y++) {

      final double top = (y * cellHeight - 1);
      final double height = (cellHeight + 2);

      final double ny = nyValues [y];


      for (int x = 0; x < resolution; x++) {

        final double nx = nxValues [x];

        double sum = 0;


        for (int index = 0; index < count; index++) {

          sum += (ampValues [index] * math.sin (freqValues [index] * (rdxValues [index] * nx + rdyValues [index] * ny) + phaseValues [index]));

        }


        final double normalized = ((sum / _amplitudeSum + 1) * 0.5);

        final int colorIndex = (normalized * 255).clamp(0, 255).round();


        paint.color = _palette [colorIndex];


        canvas.drawRect (
          Rect.fromLTWH (
            (x * cellWidth - 1),
            top,
            (cellWidth + 2),
            height
          ),
          paint
        );

      }

    }

  }


  @override bool shouldRepaint (covariant _WaterPainter oldDelegate) {

    return (

      (oldDelegate.timeNotifier != timeNotifier) ||
      (oldDelegate.scale != scale) ||
      (oldDelegate.speed != speed) ||
      (oldDelegate.sharpness != sharpness) ||
      (oldDelegate.resolution != resolution) ||
      (oldDelegate.primaryColor != primaryColor) ||
      (oldDelegate.secondaryColor != secondaryColor)

    );

  }

}