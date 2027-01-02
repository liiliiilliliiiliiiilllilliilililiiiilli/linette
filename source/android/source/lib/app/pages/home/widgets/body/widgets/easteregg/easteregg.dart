// Home page - Body - Easter egg

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/easteregg/easteregg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class EasterEgg extends HookConsumerWidget {

  const EasterEgg ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final bool isVisible = ref.watch (easterEggProvider);


    final ValueNotifier <bool> isPressed = useState (false);

    final ValueNotifier <bool> interacting = useState (false);


    final bool interactingValue = useValueListenable (interacting);


    final ObjectRef <Timer?> autoCloseTimer = useRef (null);


    final AnimationController slideController = useAnimationController (
      duration: const Duration (
        milliseconds: 200
      ),
      initialValue: 0
    );


    void stopTimer () {

      autoCloseTimer.value?.cancel ();

      autoCloseTimer.value = null;

    }


    void startTimer () {

      stopTimer ();


      autoCloseTimer.value = Timer (const Duration (seconds: 5), () {

        ref.read(easterEggProvider.notifier).state = false;

      });

    }


    useEffect (() {

      stopTimer ();


      if (isVisible && !interactingValue) {

        startTimer ();


        return stopTimer;

      }


      return null;

    }, [isVisible, interactingValue]);


    useEffect (() {

      if (isVisible) {

        slideController.forward (
          from: 0
        );

      }


      return null;

    }, [isVisible]);


    final Animation <Offset> slideAnimation = useMemoized (() {

      return (

        Tween(
          begin: const Offset (0, -1.5),
          end: Offset.zero
        ).animate(
          CurvedAnimation (
            parent: slideController,
            curve: Curves.easeOut
          )
        )

      );

    }, [slideController]);


    void onPress () {

      ref.read(easterEggProvider.notifier).state = false;

    }


    void onTapDown (details) {

      isPressed.value = true;

      interacting.value = true;

    }


    void onTapUp (details) {

      isPressed.value = false;

      interacting.value = false;

      onPress ();

    }


    void onTapCancel () {

      isPressed.value = false;

      interacting.value = false;

    }


    void onLongPressStart (details) {

      isPressed.value = false;

    }


    void onLongPressCancel () {

      isPressed.value = false;

      interacting.value = false;

    }


    final double opacity = isVisible
      ? 1
      : 0;


    return (

      Presser (
        isPressed: isPressed,
        onPress: onPress,
        onTapDown: onTapDown,
        onTapUp: onTapUp,
        onTapCancel: onTapCancel,
        onLongPressStart: onLongPressStart,
        onLongPressCancel: onLongPressCancel,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.975,
          opacityRate: 0.975,
          child: AnimatedOpacity (
            duration: const Duration (
              milliseconds: 200
            ),
            curve: Curves.easeOut,
            opacity: opacity,
            child: ClipRect (
              clipper: _TopOnlyClipper (),
              child: SlideTransition (
                position: slideAnimation,
                child: Container (
                  margin: const EdgeInsets.only (
                    top: 12,
                    left: 16,
                    right: 16
                  ),
                  padding: const EdgeInsets.symmetric (
                    horizontal: 16,
                    vertical: 8
                  ),
                  decoration: BoxDecoration (
                    borderRadius: BorderRadius.circular (12),
                    color: context.colors.easterEggBack,
                    border: Border.all (
                      width: 2,
                      color: context.colors.easterEggBorder
                    ),
                    boxShadow: [
                      BoxShadow (
                        blurRadius: 12,
                        spreadRadius: 5,
                        offset: const Offset (0, 10),
                        color: context.colors.windowShadow
                      )
                    ]
                  ),
                  child: Text (
                    context.texts.pageHomeEasterEgg,
                    style: TextStyle (
                      fontWeight: FontWeight.w600,
                      fontSize: 15.5,
                      color: context.colors.easterEggText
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



class _TopOnlyClipper extends CustomClipper <Rect> {

  @override Rect getClip (Size size) {

    return Rect.fromLTRB (0, 0, size.width, size.height + 100);

  }


  @override bool shouldReclip (covariant CustomClipper <Rect> oldClipper) {

    return false;

  }

}