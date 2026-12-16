// Home page - Body - Main - Connect - Tap hint

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/periodicpulse/periodicpulse.dart';



class TapHint extends HookWidget {

  const TapHint ({
    super.key
  });


  @override Widget build (BuildContext context) {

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


    useEffect (() => curvedAnimation.dispose, [curvedAnimation]);


    final Animation <double> scaleAnimation = useMemoized (() {

      return (

        Tween(begin: 1.0, end: 0.9875).animate(curvedAnimation)

      );

    }, [curvedAnimation]);


    final Animation <double> opacityAnimation = useMemoized (() {

      return (

        Tween(begin: 1.0, end: 0.3).animate(curvedAnimation)

      );

    }, [curvedAnimation]);


    usePeriodicPulse (
      controller,
      initialDelay: const Duration (milliseconds: 3600),
      gap: const Duration (milliseconds: 5000)
    );


    return (

      Container (
        alignment: Alignment.center,
        height: 23,
        child: ScaleTransition (
          scale: scaleAnimation,
          child: FadeTransition (
            opacity: opacityAnimation,
            child: Row (
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                SvgPicture.asset (
                  context.icons.hintTap,
                  width: 17,
                  height: 17,
                  colorFilter: ColorFilter.mode (
                    context.colors.tapHint,
                    BlendMode.srcIn
                  )
                ),
                Text (
                  context.texts.pageHomeBodyCenterTapToConnect,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w500,
                    fontSize: 17.5,
                    height: 1,
                    color: context.colors.tapHint
                  )
                )
              ]
            )
          )
        )
      )

    );

  }

}