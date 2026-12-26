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
                  isComplex: true,
                  willChange: true,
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
    _Swell (1, 0.32, 2.1, 0.90, 1, 0.07),
    _Swell (-0.38, 1, 2.7, -0.72, 0.85, -0.11),
    _Swell (0.82, -0.66, 3.9, 1.24, 0.55, 0.13),
    _Swell (-0.92, -0.28, 5.4, -1.05, 0.35, -0.09)
  ];


  static final double _amplitudeSum = _swells.fold (0, (sum, swell) => (sum + swell.amplitude));


  late final List <Color> _palette = List.generate (256, (index) {

    final double t = (index / 255);
    final double sharpT = math.pow(t, sharpness).toDouble();


    return Color.lerp (secondaryColor, primaryColor, sharpT)!;

  });


  Size? _cachedSize;

  int _cols = 0;
  int _rows = 0;

  double _cellSize = 0;

  Float64List? _nxValues;
  Float64List? _nyValues;

  List <Float64List>? _sinX;
  List <Float64List>? _cosX;
  List <Float64List>? _sinY;
  List <Float64List>? _cosY;


  final Paint _paint = Paint()..style = PaintingStyle.fill;


  _WaterPainter ({
    required this.timeNotifier,
    required this.scale,
    required this.speed,
    required this.sharpness,
    required this.resolution,
    required this.primaryColor,
    required this.secondaryColor
  }) : super (repaint: timeNotifier);


  void _buildCache (Size size) {

    _cellSize = (math.sqrt (size.width * size.height) / resolution);

    _cols = (size.width / _cellSize).ceil();
    _rows = (size.height / _cellSize).ceil();


    final double step = (scale * math.sqrt (size.height / size.width));


    _nxValues = Float64List (_cols);
    _nyValues = Float64List (_rows);


    for (int i = 0; i < _cols; i++) {

      _nxValues! [i] = (i * step);

    }


    for (int i = 0; i < _rows; i++) {

      _nyValues! [i] = (i * step);

    }


    final int count = _swells.length;


    _sinX = List.generate (count, (_) => Float64List (_cols));
    _cosX = List.generate (count, (_) => Float64List (_cols));
    _sinY = List.generate (count, (_) => Float64List (_rows));
    _cosY = List.generate (count, (_) => Float64List (_rows));


    _cachedSize = size;

  }


  @override void paint (Canvas canvas, Size size) {

    if (size.isEmpty) {

      return;

    }


    if (_cachedSize != size) {

      _buildCache (size);

    }


    final Float64List nxValues = _nxValues!;
    final Float64List nyValues = _nyValues!;

    final List <Float64List> sinXAll = _sinX!;
    final List <Float64List> cosXAll = _cosX!;
    final List <Float64List> sinYAll = _sinY!;
    final List <Float64List> cosYAll = _cosY!;

    final double cellSize = _cellSize;

    final double side = (cellSize + 2);


    final double time = (timeNotifier.value * speed);

    final int count = _swells.length;


    for (int index = 0; index < count; index++) {

      final _Swell swell = _swells [index];

      final double angle = (time * swell.rotSpeed);

      final double cosA = math.cos (angle);
      final double sinA = math.sin (angle);

      final double rdx = (swell.dx * cosA - swell.dy * sinA);
      final double rdy = (swell.dx * sinA + swell.dy * cosA);

      final double phase = (time * swell.speed);
      final double freq = swell.frequency;


      final Float64List sinX = sinXAll [index];
      final Float64List cosX = cosXAll [index];
      final Float64List sinY = sinYAll [index];
      final Float64List cosY = cosYAll [index];


      for (int i = 0; i < _cols; i++) {

        final double ax = (freq * rdx * nxValues [i] + phase);

        sinX [i] = math.sin (ax);
        cosX [i] = math.cos (ax);

      }


      for (int i = 0; i < _rows; i++) {

        final double ay = (freq * rdy * nyValues [i]);

        sinY [i] = math.sin (ay);
        cosY [i] = math.cos (ay);

      }

    }


    for (int y = 0; y < _rows; y++) {

      final double top = (y * cellSize - 1);


      for (int x = 0; x < _cols; x++) {

        double sum = 0;


        for (int index = 0; index < count; index++) {

          sum += (_swells [index].amplitude * (sinXAll [index] [x] * cosYAll [index] [y] + cosXAll [index] [x] * sinYAll [index] [y]));

        }


        final double normalized = ((sum / _amplitudeSum + 1) * 0.5);

        final int colorIndex = (normalized * 255).clamp(0, 255).round();


        _paint.color = _palette [colorIndex];


        canvas.drawRect (
          Rect.fromLTWH (
            (x * cellSize - 1),
            top,
            side,
            side
          ),
          _paint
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