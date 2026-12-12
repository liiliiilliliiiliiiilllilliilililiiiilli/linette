// Arsenal window - Content

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/bypassing/bypassing.dart';
import 'widgets/decentralization/decentralization.dart';
import 'widgets/exchange/exchange.dart';
import 'widgets/platform/platform.dart';
import 'widgets/spam/spam.dart';
import '../../models/tab/tab.dart';



class Content extends HookWidget {

  final ValueNotifier <ArsenalWindowTab> tab;
  final EdgeInsets padding;


  const Content ({
    super.key,
    required this.tab,
    required this.padding
  });


  @override Widget build (BuildContext context) {

    final ArsenalWindowTab currentTab = useValueListenable (tab);

    final ArsenalWindowTab? previousTab = usePrevious (currentTab);


    final bool isMovingRight = ((previousTab == null) || (currentTab.index >= previousTab.index));


    final Widget section = switch (currentTab) {

      ArsenalWindowTab.bypassing => const Bypassing (
        key: ValueKey (ArsenalWindowTab.bypassing)
      ),
      ArsenalWindowTab.platform => const Platform (
        key: ValueKey (ArsenalWindowTab.platform)
      ),
      ArsenalWindowTab.exchange => const Exchange (
        key: ValueKey (ArsenalWindowTab.exchange)
      ),
      ArsenalWindowTab.decentralization => const Decentralization (
        key: ValueKey (ArsenalWindowTab.decentralization)
      ),
      ArsenalWindowTab.spam => const Spam (
        key: ValueKey (ArsenalWindowTab.spam)
      )

    };


    const Duration animDuration = Duration (milliseconds: 380);


    void switchToPreviousTab () {

      final int currentIndex = currentTab.index;


      if (currentIndex > 0) {

        tab.value = ArsenalWindowTab.values [currentIndex - 1];

      }

    }


    void switchToNextTab () {

      final int currentIndex = currentTab.index;


      if (currentIndex < ArsenalWindowTab.values.length - 1) {

        tab.value = ArsenalWindowTab.values [currentIndex + 1];

      }

    }


    Widget layoutBuilder (Widget? currentChild, List <Widget> previousChildren) {

      return (

        Stack (
          alignment: Alignment.topCenter,
          children: [
            ...previousChildren,
            if (currentChild != null) (
              currentChild
            )
          ]
        )

      );

    }


    Widget transitionBuilder (Widget child, Animation <double> animation) {

      final bool isIncoming = (child.key == ValueKey (currentTab));

      const double shift = 0.07;


      final Animation <double> slideCurve = CurvedAnimation (
        parent: animation,
        curve: isIncoming
          ? Curves.easeOutCubic
          : Curves.easeInCubic
      );

      final Animation <double> fadeCurve = CurvedAnimation (
        parent: animation,
        curve: isIncoming
          ? const Interval (0.20, 1, curve: Curves.easeOut)
          : const Interval (0.45, 1, curve: Curves.easeIn)
      );


      final Offset beginOffset = isIncoming
        ? Offset (isMovingRight ? shift : -shift, 0)
        : Offset (isMovingRight ? -shift : shift, 0);


      return (

        FadeTransition (
          opacity: fadeCurve,
          child: SlideTransition (
            position: Tween <Offset> (
              begin: beginOffset,
              end: Offset.zero
            ).animate (slideCurve),
            child: Padding (
              padding: padding,
              child: child
            )
          )
        )

      );

    }


    return (

      SwiperComponent (
        onSwipeLeft: switchToPreviousTab,
        onSwipeRight: switchToNextTab,
        child: Stack (
          children: [
            AnimatedSize (
              duration: animDuration,
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher (
                duration: animDuration,
                switchInCurve: Curves.linear,
                switchOutCurve: Curves.linear,
                layoutBuilder: layoutBuilder,
                transitionBuilder: transitionBuilder,
                child: section
              )
            ),
            Positioned (  // Левое исчезновение
              width: padding.left,
              top: 0,
              left: 0,
              bottom: 0,
              child: IgnorePointer (
                child: Container (
                  decoration: BoxDecoration (
                    gradient: LinearGradient (
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        context.colors.windowBodyBack,
                        context.colors.windowBodyBack,
                        context.colors.windowBodyBack.withAlpha (0)
                      ],
                      stops: const [0, 0.35, 1]
                    )
                  )
                )
              )
            ),
            Positioned (  // Правое исчезновение
              width: padding.right,
              top: 0,
              right: 0,
              bottom: 0,
              child: IgnorePointer (
                child: Container (
                  decoration: BoxDecoration (
                    gradient: LinearGradient (
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: [
                        context.colors.windowBodyBack,
                        context.colors.windowBodyBack,
                        context.colors.windowBodyBack.withAlpha (0)
                      ],
                      stops: const [0, 0.35, 1]
                    )
                  )
                )
              )
            )
          ]
        )
      )

    );

  }

}