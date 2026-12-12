// Swiper global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/methods/methods.dart';



class SwiperComponent extends HookWidget {

  final void Function ()? onSwipeLeft;
  final void Function ()? onSwipeRight;
  final Widget child;


  const SwiperComponent ({
    super.key,
    this.onSwipeLeft,
    this.onSwipeRight,
    required this.child
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <double> startX = useState (0);

    final ObjectRef <bool> hasTriggered = useRef (false);
    final ObjectRef <bool> startedWithKeyboard = useRef (false);


    const double safeZone = 45;

    final double screenWidth = context.methods.getScreenWidth (context);

    final bool isKeyboardOpen = (MediaQuery.viewInsetsOf(context).bottom > 0);


    void onHorizontalDragStart (DragStartDetails details) {

      startedWithKeyboard.value = isKeyboardOpen;

      if (!isKeyboardOpen) {

        startX.value = details.globalPosition.dx;

        hasTriggered.value = false;

      }

    }


    void onHorizontalDragUpdate (DragUpdateDetails details) {

      if (!startedWithKeyboard.value && !isKeyboardOpen) {

        if (hasTriggered.value) {

          return;

        }

        if (details.delta.dx > 10) {

          if (startX.value > safeZone) {

            hasTriggered.value = true;

            onSwipeLeft?.call ();

          }

        }

        else if (details.delta.dx < -10) {

          if (startX.value < (screenWidth - safeZone)) {

            hasTriggered.value = true;

            onSwipeRight?.call ();

          }

        }

      }

    }


    return (

      GestureDetector (
        behavior: HitTestBehavior.translucent,
        onHorizontalDragStart: onHorizontalDragStart,
        onHorizontalDragUpdate: onHorizontalDragUpdate,
        child: child
      )

    );

  }

}