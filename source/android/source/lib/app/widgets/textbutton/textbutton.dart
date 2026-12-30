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


    final List <String> lines = text.split ('\n');


    final CrossAxisAlignment crossAlign = isExpanded
      ? CrossAxisAlignment.start
      : CrossAxisAlignment.center;


    final TextAlign textAlign = isExpanded
      ? TextAlign.left
      : TextAlign.center;


    final Widget textWidget = Column (
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAlign,
      children: [
        for (final String line in lines) (
          Text (
            line,
            textAlign: textAlign,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: color,
              height: 0
            )
          )
        )
      ]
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
            child: LayoutBuilder (
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget textChild;
                if (isExpanded) {
                  textChild = Expanded (
                    child: textWidget
                  );
                }
                else if (constraints.maxWidth.isFinite) {
                  textChild = Flexible (
                    child: textWidget
                  );
                }
                else {
                  textChild = textWidget;
                }
                return (
                  Row (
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
                      textChild,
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
                );
              }
            )
          )
        )
      )

    );

  }

}