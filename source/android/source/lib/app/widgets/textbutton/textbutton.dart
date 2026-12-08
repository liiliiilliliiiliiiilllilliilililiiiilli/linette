// Text button global widget

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'package:linette/app/widgets/textbutton/models/color/color.dart';
import 'models/icons/icons.dart';



class TextButtonComponent extends HookWidget {

  final String text;
  final bool isExpanded;
  final void Function ()? onPress;
  final TextButtonIcons? icons;
  final TextButtonColor colorAccent;


  const TextButtonComponent (
    this.text, {
    super.key,
    this.isExpanded = false,
    required this.onPress,
    this.icons,
    this.colorAccent = TextButtonColor.green
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final MainAxisSize mainAxisSize;
    final double scaleRate;


    switch (isExpanded) {

      case true:

        mainAxisSize = MainAxisSize.max;
        scaleRate = 0.9825;

        break;

      case false:

        mainAxisSize = MainAxisSize.min;
        scaleRate = 0.97;

        break;

    }


    final Color color = switch (colorAccent) {

      TextButtonColor.green => context.colors.textButton,
      TextButtonColor.grey => context.colors.textButtonSecondary

    };


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: Padding (
          padding: const EdgeInsets.all (8),
          child: PresserAnimator (
            isPressed: isPressed,
            scaleRate: scaleRate,
            child: Row (
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: mainAxisSize,
              spacing: 8,
              children: [
                if (icons case final icons?) ... [
                  if (icons.left case final iconsLeft?) ... [
                    Transform.translate (
                      offset: iconsLeft.offset,
                      child: Transform.rotate (
                        angle: iconsLeft.angle * math.pi / 180,
                        child: SvgPicture.asset (
                          iconsLeft.asset,
                          width: iconsLeft.size,
                          height: iconsLeft.size,
                          colorFilter: ColorFilter.mode (
                            color,
                            BlendMode.srcIn
                          )
                        )
                      )
                    )
                  ]
                ],
                Container (
                  alignment: Alignment.center,
                  child: Text (
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle (
                      fontFamily: context.fonts.archivo,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: color
                    )
                  )
                ),
                if (isExpanded) (
                  const Spacer ()
                ),
                if (icons case final icons?) ... [
                  if (icons.right case final iconsRight?) ... [
                    Transform.translate (
                      offset: iconsRight.offset,
                      child: Transform.rotate (
                        angle: iconsRight.angle * math.pi / 180,
                        child: SvgPicture.asset (
                          iconsRight.asset,
                          width: iconsRight.size,
                          height: iconsRight.size,
                          colorFilter: ColorFilter.mode (
                            color,
                            BlendMode.srcIn
                          )
                        )
                      )
                    )
                  ]
                ]
              ]
            )
          )
        )
      )

    );

  }

}