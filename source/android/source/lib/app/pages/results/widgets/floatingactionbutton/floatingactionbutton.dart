// Results page - Floating action button component

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/hooks/usescrollfab/usescrollfab.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/button/button.dart';
import 'package:linette/app/widgets/button/models/icon/icon.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';



class FloatingActionButtonComponent extends HookWidget {

  final void Function () onPress;
  final ScrollFabMode scrollFabMode;


  const FloatingActionButtonComponent ({
    super.key,
    required this.onPress,
    required this.scrollFabMode
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    final ObjectRef <bool> wasToTop = useRef (true);


    final bool isVisible = (scrollFabMode != ScrollFabMode.hidden);


    if (isVisible) {

      wasToTop.value = (scrollFabMode == ScrollFabMode.toTop);

    }


    final bool ignoring;
    final double opacity;


    switch (isVisible) {

      case true:

        ignoring = false;
        opacity = 1;

        break;

      case false:

        ignoring = true;
        opacity = 0;

        break;

    }


    final String text;
    final double angle;


    switch (wasToTop.value) {

      case true:

        text = context.texts.pageResultsFloatingActionButtonUp;
        angle = -90;

        break;

      case false:

        text = context.texts.pageResultsFloatingActionButtonDown;
        angle = 90;

        break;

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: IgnorePointer (
          ignoring: ignoring,
          child: AnimatedOpacity (
            opacity: opacity,
            duration: const Duration (
              milliseconds: 250
            ),
            curve: Curves.easeInOut,
            child: ClipRect (
              child: AnimatedSize (
                duration: const Duration (
                  milliseconds: 125
                ),
                curve: Curves.easeInOut,
                alignment: Alignment.center,
                child: AnimatedSwitcher (
                  duration: const Duration (
                    milliseconds: 0
                  ),
                  child: ButtonComponent (
                    key: ValueKey (wasToTop.value),
                    text,
                    onPress: onPress,
                    iconsInner: ButtonIcons (
                      left: ButtonIcon (
                        context.icons.buttonAppBarBack,
                        angle: angle
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )

    );

  }

}