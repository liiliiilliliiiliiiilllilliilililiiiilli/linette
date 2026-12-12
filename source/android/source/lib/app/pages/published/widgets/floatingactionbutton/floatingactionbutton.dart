// Published page - Floating action button component

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/usescrollfab/usescrollfab.dart';
import 'package:linette/app/widgets/button/button.dart';
import 'package:linette/app/widgets/button/widgets/text/text.dart';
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

    final AnimationController visibility = useAnimationController (
      duration: const Duration (
        milliseconds: 250
      ),
      reverseDuration: const Duration (
        milliseconds: 250
      ),
      initialValue: 0
    );


    final ValueNotifier <bool> shownToTop = useState (true);

    final ValueNotifier <int> contentRevision = useState (0);

    final ObjectRef <int> request = useRef (0);


    useEffect (() {

      request.value += 1;


      final int myRequest = request.value;


      final bool targetVisible = (scrollFabMode != ScrollFabMode.hidden);

      final bool targetToTop = (scrollFabMode == ScrollFabMode.toTop);


      () async {

        if (!targetVisible) {

          await visibility.reverse ();


          return;

        }


        if (visibility.status == AnimationStatus.reverse) {

          await visibility.reverse ();


          if (request.value != myRequest) {

            return;

          }

        }


        if (visibility.isDismissed) {

          shownToTop.value = targetToTop;

          contentRevision.value += 1;

          await visibility.forward ();


          return;

        }


        shownToTop.value = targetToTop;

      } ();


      return null;

    }, [scrollFabMode]);


    final String textUp = context.texts.pagePublishedFloatingActionButton_1;

    final String textDown = context.texts.pagePublishedFloatingActionButton_2;


    final bool isDownWider = useMemoized (() {

      final TextStyle style = TextComponent.styleOf (context);

      final TextDirection direction = Directionality.of (context);

      final TextScaler scaler = MediaQuery.textScalerOf (context);


      double measure (String value) {

        final TextPainter painter = TextPainter(
          text: TextSpan (
            text: value,
            style: style
          ),
          textDirection: direction,
          textScaler: scaler,
          maxLines: 1
        )..layout();


        final double width = painter.width;


        painter.dispose ();


        return width;

      }


      return (measure (textDown) > measure (textUp));

    }, [textUp, textDown]);


    final String text = shownToTop.value
      ? textUp
      : textDown;


    final double angle = shownToTop.value
      ? -90
      : (isDownWider ? -270 : 90);


    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    final bool ignoring = visibility.value < 1;


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: AnimatedBuilder (
          animation: visibility,
          child: ButtonComponent (
            text,
            onPress: onPress,
            animateContent: true,
            contentResetToken: contentRevision.value,
            iconsInner: ButtonIcons (
              left: ButtonIcon (
                context.icons.buttonAppBarBack,
                angle: angle
              )
            )
          ),
          builder: (BuildContext context, Widget? child) {
            return (
              IgnorePointer (
                ignoring: ignoring,
                child: FadeTransition (
                  opacity: visibility,
                  child: child
                )
              )
            );
          }
        )
      )

    );

  }

}