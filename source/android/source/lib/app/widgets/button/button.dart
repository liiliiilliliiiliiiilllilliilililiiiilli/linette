// Button global widget

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/icon/icon.dart';



class ButtonComponent extends HookWidget {

  final String text;
  final void Function () onPress;
  final ButtonIcons? icons;
  final ButtonIcons? iconsInner;


  const ButtonComponent (
    this.text, {
    super.key,
    required this.onPress,
    this.icons,
    this.iconsInner
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final AnimationController controller = useAnimationController (
      duration: const Duration (
        milliseconds: 1100
      ),
      initialValue: 0
    );


    final CurvedAnimation curvedAnimation = CurvedAnimation (
      parent: controller,
      curve: Curves.easeInOut
    );


    final Animation <Offset> slideAnimation = useMemoized (() {

      return (

        Tween(begin: const Offset (0, 0), end: const Offset (0.21, 0)).animate(curvedAnimation)

      );

    }, [controller]);


    useEffect (() {  // Анимация начинается с середины

      Timer? initialTimer;
      Timer? periodicTimer;


      initialTimer = Timer (const Duration (milliseconds: 2500), () {

        controller.forward().then((_) => controller.reverse ());

        periodicTimer = Timer.periodic (const Duration (milliseconds: 5000), (t) async {

          await controller.forward ();
          await controller.reverse ();

        });

      });


      return () {

        initialTimer?.cancel ();
        periodicTimer?.cancel ();

      };

    }, const []);


    final double paddingLeft = (iconsInner?.left != null)
      ? 12
      : 16.5;


    final double paddingRight = (iconsInner?.right != null)
      ? 12
      : 16.5;


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: Padding (
          padding: const EdgeInsets.all (8),
          child: PresserAnimator (
            isPressed: isPressed,
            scaleRate: 0.97,
            child: Row (
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                if (icons case final icons?) ... [
                  if (icons.right case final iconRight?) ... [
                    Opacity (
                      opacity: 0,
                      child: SlideTransition (
                        position: slideAnimation,
                        child: Transform.translate (
                          offset: iconRight.offset,
                          child: Transform.rotate (
                            angle: iconRight.angle * math.pi / 180,
                            child: SvgPicture.asset (
                              iconRight.asset,
                              width: iconRight.size,
                              height: iconRight.size,
                              colorFilter: ColorFilter.mode (
                                context.colors.buttonIconOuter,
                                BlendMode.srcIn
                              )
                            )
                          )
                        )
                      )
                    )
                  ]
                ],
                Container (
                  alignment: Alignment.center,
                  height: 40,
                  padding: EdgeInsets.only (
                    top: 7.5,
                    left: paddingLeft,
                    right: paddingRight,
                    bottom: 7.5
                  ),
                  decoration: BoxDecoration (
                    borderRadius: BorderRadius.circular (10),
                    color: context.colors.buttonBack
                  ),
                  child: Row (
                    spacing: 8,
                    children: [
                      if (iconsInner case final iconsInner?) ... [
                        if (iconsInner.left case final iconInnerLeft?) ... [
                          Transform.translate (
                            offset: iconInnerLeft.offset,
                            child: Transform.rotate (
                              angle: iconInnerLeft.angle * math.pi / 180,
                              child: SvgPicture.asset (
                                iconInnerLeft.asset,
                                width: iconInnerLeft.size,
                                height: iconInnerLeft.size,
                                colorFilter: ColorFilter.mode (
                                  context.colors.buttonIconInner,
                                  BlendMode.srcIn
                                )
                              )
                            )
                          )
                        ]
                      ],
                      Text (
                        text,
                        style: TextStyle (
                          fontFamily: context.fonts.archivo,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: context.colors.buttonText
                        )
                      ),
                      if (iconsInner case final iconsInner?) ... [
                        if (iconsInner.right case final iconInnerRight?) ... [
                          Transform.translate (
                            offset: iconInnerRight.offset,
                            child: Transform.rotate (
                              angle: iconInnerRight.angle * math.pi / 180,
                              child: SvgPicture.asset (
                                iconInnerRight.asset,
                                width: iconInnerRight.size,
                                height: iconInnerRight.size,
                                colorFilter: ColorFilter.mode (
                                  context.colors.buttonIconInner,
                                  BlendMode.srcIn
                                )
                              )
                            )
                          )
                        ]
                      ]
                    ]
                  )
                ),
                if (icons case final icons?) ... [
                  if (icons.right case final iconRight?) ... [
                    SlideTransition (
                      position: slideAnimation,
                      child: Transform.translate (
                        offset: iconRight.offset,
                        child: Transform.rotate (
                          angle: iconRight.angle * math.pi / 180,
                          child: SvgPicture.asset (
                            iconRight.asset,
                            width: iconRight.size,
                            height: iconRight.size,
                            colorFilter: ColorFilter.mode (
                              context.colors.buttonIconOuter,
                              BlendMode.srcIn
                            )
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