// Text button global widget

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/icons/icons.dart';
import 'models/type/type.dart';



class TextButtonComponent extends HookWidget {

  final String text;
  final bool isExpanded;
  final void Function ()? onPress;
  final TextButtonIcons? icons;
  final TextButtonType type;


  const TextButtonComponent (
    this.text, {
    super.key,
    this.isExpanded = false,
    required this.onPress,
    this.icons,
    this.type = TextButtonType.regular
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


    final Color color = switch (type) {

      TextButtonType.regular => context.colors.textButton,
      TextButtonType.secondary => context.colors.textButtonSecondary

    };


    final Widget textWidget = Container (
      alignment: Alignment.centerLeft,
      child: Text (
        text,
        textAlign: TextAlign.left,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: color
        )
      )
    );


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
                (isExpanded) ? (
                  Expanded (
                    child: textWidget
                  )
                ) : (
                  textWidget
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