// Control page - Body - Sorting tips - Tips - Tip

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class Tip extends HookWidget {

  final String text;
  final String icon;


  const Tip (
    this.text, {
    super.key,
    required this.icon
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      return;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.9775,
          child: Row (
            mainAxisSize: MainAxisSize.min,
            spacing: 8 * 1.5,
            children: [
              Container (
                padding: const EdgeInsets.all (12),
                decoration: BoxDecoration (
                  border: Border.all (
                    width: 2,
                    color: context.colors.sortingTipLeftBorder
                  ),
                  borderRadius: BorderRadius.circular (12),
                  color: context.colors.sortingTipLeftBack
                ),
                child: SvgPicture.asset (
                  icon,
                  width: 23,
                  height: 23,
                  colorFilter: ColorFilter.mode (
                    context.colors.sortingTipLeftIcon,
                    BlendMode.srcIn
                  )
                )
              ),
              Text (
                text,
                softWrap: true,
                style: TextStyle (
                  fontFamily: context.fonts.archivo,
                  fontWeight: FontWeight.w600,
                  fontSize: 15.5,
                  color: context.colors.sortingTipText
                )
              ),
              Transform.translate (
                offset: const Offset (0, 1.25),
                child: SvgPicture.asset (
                  context.icons.buttonGo,
                  width: 12.5,
                  height: 12.5,
                  colorFilter: ColorFilter.mode (
                    context.colors.sortingTipRightIcon,
                    BlendMode.srcIn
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