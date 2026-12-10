// Button global widget

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'widgets/innericon/innericon.dart';
import 'widgets/text/text.dart';
import 'models/icon/icon.dart';



class ButtonComponent extends HookWidget {

  final String text;
  final void Function () onPress;
  final ButtonIcons? icons;
  final ButtonIcons? iconsInner;
  final bool animateContent;
  final Duration contentAnimationDuration;
  final Curve contentAnimationCurve;
  final Object? contentResetToken;


  const ButtonComponent (
    this.text, {
    super.key,
    required this.onPress,
    this.icons,
    this.iconsInner,
    this.animateContent = false,
    this.contentAnimationDuration = const Duration (milliseconds: 250),
    this.contentAnimationCurve = Curves.easeInOutCubic,
    this.contentResetToken
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final AnimationController controller = useAnimationController (
      duration: const Duration (
        milliseconds: 1100
      ),
      initialValue: 0
    );


    final CurvedAnimation curvedAnimation = useMemoized (() {

      return (

        CurvedAnimation (
          parent: controller,
          curve: Curves.easeInOut
        )

      );

    }, [controller]);


    useEffect (() {

      return () => curvedAnimation.dispose ();

    }, [curvedAnimation]);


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
                  key: ValueKey <Object?> (contentResetToken),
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
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: [
                      if (iconsInner case final innerIcons?) ... [
                        if (innerIcons.left case final leftIcon?) (
                          InnerIconComponent (
                            leftIcon,
                            isAnimated: animateContent,
                            duration: contentAnimationDuration,
                            curve: contentAnimationCurve
                          )
                        )
                      ],
                      TextComponent (
                        text,
                        isAnimated: animateContent,
                        duration: contentAnimationDuration,
                        curve: contentAnimationCurve
                      ),
                      if (iconsInner case final innerIcons?) ... [
                        if (innerIcons.right case final rightIcon?) (
                          InnerIconComponent (
                            rightIcon,
                            isAnimated: animateContent,
                            duration: contentAnimationDuration,
                            curve: contentAnimationCurve
                          )
                        )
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