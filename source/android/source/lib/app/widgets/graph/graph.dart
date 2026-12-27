// Graph global widget

import 'dart:math' as math;
import 'package:flutter/material.dart';



class Graph extends StatelessWidget {

  final List <double> values;
  final double width;
  final double height;
  final Color colorLine;
  final Color colorLineDrop;
  final Color colorDotBack;
  final Color colorDotBorderInside;
  final Color colorDotBorderOutside;
  final double strokeWidth;
  final double dotRadius;
  final double dotBorderWidth;
  final int minPoints;
  final double pointSpacing;


  const Graph (
    this.values, {
    super.key,
    this.width = 80,
    this.height = 40,
    required this.colorLine,
    required this.colorLineDrop,
    required this.colorDotBack,
    required this.colorDotBorderInside,
    required this.colorDotBorderOutside,
    this.strokeWidth = 2,
    this.dotRadius = 2.5,
    this.dotBorderWidth = 1.5,
    this.minPoints = 3,
    this.pointSpacing = 14
  });


  @override Widget build (BuildContext context) {

    return (

      SizedBox (
        width: width,
        height: height,
        child: LayoutBuilder (
          builder: (BuildContext context, BoxConstraints constraints) {
            final int fit = (constraints.maxWidth / pointSpacing).floor();
            final int maxPoints = math.min (
              values.length,
              math.max (minPoints, fit)
            );
            final List <double> visible = (values.length > maxPoints)
              ? values.sublist (values.length - maxPoints)
              : values;
            return (
              CustomPaint (
                painter: _GraphPainter (
                  values: visible,
                  colorLine: colorLine,
                  colorLineDrop: colorLineDrop,
                  colorDotBack: colorDotBack,
                  colorDotBorderInside: colorDotBorderInside,
                  colorDotBorderOutside: colorDotBorderOutside,
                  strokeWidth: strokeWidth,
                  dotRadius: dotRadius,
                  dotBorderWidth: dotBorderWidth
                )
              )
            );
          }
        )
      )

    );

  }

}



class _GraphPainter extends CustomPainter {

  final List <double> values;
  final Color colorLine;
  final Color colorLineDrop;
  final Color colorDotBack;
  final Color colorDotBorderInside;
  final Color colorDotBorderOutside;
  final double strokeWidth;
  final double dotRadius;
  final double dotBorderWidth;


  static const double dropLineStrokeWidth = 1.5;

  static const double dropDashLength = 3;

  static const double dropDashGap = 3;


  const _GraphPainter ({
    required this.values,
    required this.colorLine,
    required this.colorLineDrop,
    required this.colorDotBack,
    required this.colorDotBorderInside,
    required this.colorDotBorderOutside,
    required this.strokeWidth,
    required this.dotRadius,
    required this.dotBorderWidth
  });


  @override void paint (Canvas canvas, Size size) {

    if (values.isEmpty) {

      return;

    }


    final double dotExtent = (dotRadius + (dotBorderWidth * 1.5));

    final double lineExtent = (strokeWidth / 2);

    final double inset = (dotExtent > lineExtent)
      ? dotExtent
      : lineExtent;


    final Rect rect = Rect.fromLTWH (
      inset,
      inset,
      size.width - inset * 2,
      size.height - inset * 2
    );


    double min = values.first;
    double max = values.first;


    for (final double value in values) {

      if (value < min) {

        min = value;

      }

      if (value > max) {

        max = value;

      }

    }


    final double range = (max - min);

    final int count = values.length;


    final List <Offset> points = [];


    for (int index = 0; index < count; index++) {

      final double x = (count == 1)
        ? rect.center.dx
        : rect.left + ((index / (count - 1)) * rect.width);


      final double normalized = (range == 0)
        ? 0.5
        : ((values [index] - min) / range);


      final double y = (rect.bottom - normalized * rect.height);


      points.add (Offset (x, y));

    }


    final Paint dropPaint = Paint ()
      ..color = colorLineDrop
      ..style = PaintingStyle.stroke
      ..strokeWidth = dropLineStrokeWidth
      ..strokeCap = StrokeCap.round;


    for (final Offset point in points) {

      double y = rect.bottom;


      while (y > point.dy) {

        final double dashTop = ((y - dropDashLength) < point.dy)
          ? point.dy
          : (y - dropDashLength);


        canvas.drawLine (Offset (point.dx, y), Offset (point.dx, dashTop), dropPaint);


        y -= (dropDashLength + dropDashGap);

      }

    }


    final Paint linePaint = Paint ()
      ..color = colorLine
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;


    final Path path = Path ()
      ..moveTo (points.first.dx, points.first.dy);


    for (int index = 1; index < points.length; index++) {

      path.lineTo (points[index].dx, points[index].dy);

    }


    canvas.drawPath (path, linePaint);


    final Paint dotBackPaint = Paint ()
      ..color = colorDotBack;


    final Paint dotBorderInsidePaint = Paint ()
      ..color = colorDotBorderInside
      ..style = PaintingStyle.stroke
      ..strokeWidth = dotBorderWidth;


    final Paint dotBorderOutsidePaint = Paint ()
      ..color = colorDotBorderOutside
      ..style = PaintingStyle.stroke
      ..strokeWidth = dotBorderWidth;


    for (final Offset point in points) {

      canvas.drawCircle (point, dotRadius, dotBackPaint);

      canvas.drawCircle (point, dotRadius, dotBorderInsidePaint);

      canvas.drawCircle (point, (dotRadius + dotBorderWidth), dotBorderOutsidePaint);

    }

  }


  @override bool shouldRepaint (covariant _GraphPainter oldDelegate) {

    return (

      (oldDelegate.values != values) ||
      (oldDelegate.colorLine != colorLine) ||
      (oldDelegate.colorLineDrop != colorLineDrop) ||
      (oldDelegate.colorDotBack != colorDotBack) ||
      (oldDelegate.colorDotBorderInside != colorDotBorderInside) ||
      (oldDelegate.colorDotBorderOutside != colorDotBorderOutside) ||
      (oldDelegate.strokeWidth != strokeWidth) ||
      (oldDelegate.dotRadius != dotRadius) ||
      (oldDelegate.dotBorderWidth != dotBorderWidth)

    );

  }

}