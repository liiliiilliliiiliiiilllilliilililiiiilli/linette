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

  final ScrollFabMode mode;
  final void Function () onPress;


  const FloatingActionButtonComponent ({
    super.key,
    required this.mode,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    final bool isVisible = (mode != ScrollFabMode.hidden);


    final ObjectRef <bool> wasToTop = useRef (true);


    if (isVisible) {

      wasToTop.value = (mode == ScrollFabMode.toTop);

    }


    final bool isToTop = wasToTop.value;


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: IgnorePointer (
          ignoring: !isVisible,
          child: AnimatedOpacity (
            opacity: isVisible ? 1 : 0,
            duration: const Duration (milliseconds: 250),
            curve: Curves.easeInOut,
            child: ClipRect (
              child: AnimatedSize (
                duration: const Duration (milliseconds: 125),
                curve: Curves.easeInOut,
                alignment: Alignment.center,
                child: AnimatedSwitcher (
                  duration: const Duration (milliseconds: 0),
                  child: ButtonComponent (
                    key: ValueKey (isToTop),
                    isToTop
                      ? context.texts.pageResultsFloatingActionButtonUp
                      : context.texts.pageResultsFloatingActionButtonDown,
                    onPress: onPress,
                    iconsInner: ButtonIcons (
                      left: ButtonIcon (
                        context.icons.buttonAppBarBack,
                        angle: isToTop ? -90 : 90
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