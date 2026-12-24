// Choose box global widget

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';



class ChooseBox extends HookWidget {

  final bool isVisible;
  final bool isSelected;


  const ChooseBox ({
    super.key,
    required this.isVisible,
    required this.isSelected
  });


  @override Widget build (BuildContext context) {

    final AnimationController controller = useAnimationController (
      duration: const Duration (milliseconds: 150),
      reverseDuration: const Duration (milliseconds: 150)
    );


    final CurvedAnimation curved = useMemoized (() {

      return CurvedAnimation (
        parent: controller,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn
      );

    }, [controller]);


    useEffect (() {

      return () => curved.dispose ();

    }, [curved]);


    final ObjectRef <bool> initialized = useRef (false);


    useEffect (() {

      if (!initialized.value) {

        initialized.value = true;

        controller.value = isVisible
          ? 1
          : 0;


        return null;

      }


      final Timer timer = Timer (const Duration (milliseconds: 150), () {

        if (isVisible) {

          controller.forward ();

        }

        else {

          controller.reverse ();

        }

      });


      return () => timer.cancel ();

    }, [isVisible]);


    final Color colorBack;
    final Color colorBorder;


    switch (isSelected) {

      case true:

        colorBack = context.colors.radioButtonBackChosen;
        colorBorder = context.colors.radioButtonBorderChosen;

        break;

      case false:

        colorBack = context.colors.radioButtonBackNotChosen;
        colorBorder = context.colors.radioButtonBorderNotChosen;

        break;

    }


    return (

      AnimatedBuilder (
        animation: curved,
        builder: (BuildContext context, Widget? child) {
          final double t = curved.value;
          return (
            ClipRect (
              child: Align (
                alignment: Alignment.centerLeft,
                widthFactor: t,
                child: Opacity (
                  opacity: t,
                  child: child
                )
              )
            )
          );
        },
        child: Padding (
          padding: const EdgeInsets.only (
            right: 8
          ),
          child: AnimatedContainer (
            key: ValueKey (context.colors),
            duration: const Duration (
              milliseconds: 150
            ),
            curve: Curves.easeOut,
            decoration: BoxDecoration (
              border: Border.all (
                width: 1.5,
                color: colorBorder
              ),
              borderRadius: BorderRadius.circular (6),
              color: context.colors.radioButtonBack
            ),
            child: Padding (
              padding: const EdgeInsets.all (2.5),
              child: AnimatedContainer (
                key: ValueKey (context.colors),
                duration: const Duration (
                  milliseconds: 150
                ),
                curve: Curves.easeOut,
                width: 11,
                height: 11,
                decoration: BoxDecoration (
                  borderRadius: BorderRadius.circular (2.5),
                  color: colorBack
                )
              )
            )
          )
        )
      )

    );

  }

}