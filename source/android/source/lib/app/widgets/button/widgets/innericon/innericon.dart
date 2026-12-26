// Button global widget - Inner icon

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import '../../models/icon/icon.dart';



class InnerIconComponent extends StatelessWidget {

  final ButtonIcon icon;
  final bool isAnimated;
  final Duration duration;
  final Curve curve;


  const InnerIconComponent (
    this.icon, {
    super.key,
    required this.isAnimated,
    required this.duration,
    required this.curve
  });


  @override Widget build (BuildContext context) {

    return (

      Transform.translate (
        offset: icon.offset,
        child: (isAnimated) ? (
          AnimatedRotation (
            duration: duration,
            curve: curve,
            turns: icon.angle / 360,
            child: SvgPicture.asset (
              icon.asset,
              width: icon.size,
              height: icon.size,
              colorFilter: ColorFilter.mode (
                context.colors.buttonIconInside,
                BlendMode.srcIn
              )
            )
          )
        ) : (
          Transform.rotate (
            angle: icon.angle * math.pi / 180,
            child: SvgPicture.asset (
              icon.asset,
              width: icon.size,
              height: icon.size,
              colorFilter: ColorFilter.mode (
                context.colors.buttonIconInside,
                BlendMode.srcIn
              )
            )
          )
        )
      )

    );

  }

}