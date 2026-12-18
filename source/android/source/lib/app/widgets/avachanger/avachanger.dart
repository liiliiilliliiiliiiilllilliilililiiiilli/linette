// Ava changer global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class AvaChanger extends HookWidget {

  final String asset;
  final String text;


  const AvaChanger (
    this.asset, {
    super.key,
    required this.text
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
          child: Container (
            width: 128,
            height: 128,
            padding: const EdgeInsets.all (4),
            decoration: BoxDecoration (
              shape: BoxShape.circle,
              border: Border.all (
                width: 1.75,
                color: context.colors.circleBorder
              ),
              color: context.colors.circleBack
            ),
            clipBehavior: Clip.antiAlias,
            child: ClipOval (
              child: Stack (
                fit: StackFit.expand,
                children: [
                  Image.asset (
                    asset,
                    fit: BoxFit.cover
                  ),
                  ColoredBox (
                    color: context.colors.windowBodyAccountDataAvaChangerOverlay
                  ),
                  Center (
                    child: SvgPicture.asset (
                      context.icons.windowBodyAccountDataAvaChangerEdit,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode (
                        context.colors.windowBodyAccountDataAvaChangerEdit,
                        BlendMode.srcIn
                      )
                    )
                  )
                ]
              )
            )
          )
        )
      )

    );

  }

}