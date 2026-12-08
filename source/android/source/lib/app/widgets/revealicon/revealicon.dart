// Reveal icon global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



class RevealIcon extends HookWidget {

  final bool isVisible;
  final Widget child;


  const RevealIcon ({
    super.key,
    required this.isVisible,
    required this.child
  });


  @override Widget build (BuildContext context) {

    final AnimationController controller = useAnimationController (
      duration: const Duration (milliseconds: 150),
      reverseDuration: const Duration (milliseconds: 150)
    );


    final CurvedAnimation curved = useMemoized (() {

      return (
        CurvedAnimation (
          parent: controller,
          curve: Curves.easeOut,
          reverseCurve: Curves.easeIn
        )
      );

    }, [controller]);


    useEffect (() {

      return () => curved.dispose ();

    }, [curved]);


    // Чтобы при первом появлении на странице не было анимации "входа":

    final ObjectRef <bool> initialized = useRef (false);


    useEffect (() {

      if (!initialized.value) {

        initialized.value = true;

        controller.value = isVisible
          ? 1.0
          : 0.0;


        return null;

      }


      if (isVisible) {

        controller.forward ();

      }

      else {

        controller.reverse ();

      }


      return null;

    }, [isVisible]);


    return (

      AnimatedBuilder (
        animation: curved,
        builder: (BuildContext context, Widget? child) {
          final double t = curved.value;
          return (
            ClipRect (
              child: Align (
                alignment: Alignment.centerRight,
                widthFactor: t,
                child: Opacity (
                  opacity: t,
                  child: child
                )
              )
            )
          );
        },
        child: child
      )

    );

  }

}