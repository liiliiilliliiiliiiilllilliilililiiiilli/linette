// Keyboard shift global widget

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/widgets/statusbardarkening/statusbardarkening.dart';



class KeyboardShift extends HookWidget {

  final Widget child;
  final double bottomThreshold;
  final bool hasStatusBarDarkening;


  const KeyboardShift ({
    super.key,
    required this.child,
    this.bottomThreshold = 0.33,
    this.hasStatusBarDarkening = true
  });


  @override Widget build (BuildContext context) {

    final AnimationController shiftController = useAnimationController (
      lowerBound: -2000,
      upperBound: 0,
      initialValue: 0
    );

    final ObjectRef <FocusNode?> activeNode = useRef (null);
    final ObjectRef <double?> initialFieldBottomY = useRef (null);
    final ObjectRef <Timer?> fallbackResetTimer = useRef (null);


    void resetToZero ({bool smooth = true}) {

      fallbackResetTimer.value?.cancel ();
      fallbackResetTimer.value = null;
      initialFieldBottomY.value = null;


      if (shiftController.value == 0) {

        return;

      }


      if (smooth) {

        shiftController.animateTo (
          0,
          duration: const Duration (
            milliseconds: 120
          ),
          curve: Curves.easeOutCubic
        );

      }

      else {

        shiftController.stop ();
        shiftController.value = 0;

      }

    }


    void captureFieldPosition (FocusNode? node) {

      final BuildContext? focusContext = node?.context;


      if ((node == null) || (focusContext == null) || (!focusContext.mounted)) {

        return;

      }


      final RenderObject? renderObject = focusContext.findRenderObject ();


      if ((renderObject is! RenderBox) || (!renderObject.hasSize)) {

        return;

      }


      final Offset globalOffset = renderObject.localToGlobal (Offset.zero);
      final double fieldHeight = renderObject.size.height;


      initialFieldBottomY.value = (globalOffset.dy - shiftController.value) + fieldHeight;

    }


    void updateShift ({required bool smooth}) {

      final double keyboardHeight = MediaQuery.viewInsetsOf (context).bottom;


      if (keyboardHeight <= 0) {

        if (activeNode.value == null) {

          resetToZero (
            smooth: true
          );

        }


        return;

      }


      final double? savedBottomY = initialFieldBottomY.value;


      if (savedBottomY == null) {

        return;

      }


      final double screenHeight = MediaQuery.sizeOf (context).height;
      final double visibleHeight = screenHeight - keyboardHeight;

      final double clampedThreshold = bottomThreshold.clamp (0, 1);
      final double maxAllowedBottomY = visibleHeight * (1 - clampedThreshold);


      double nextShift = 0;


      if (savedBottomY > maxAllowedBottomY) {

        nextShift = maxAllowedBottomY - savedBottomY;

        if (nextShift < -keyboardHeight) {

          nextShift = -keyboardHeight;

        }

      }


      if ((activeNode.value == null) && (nextShift < shiftController.value)) {

        nextShift = shiftController.value;

      }


      if ((nextShift - shiftController.value).abs () < 0.1) {

        return;

      }


      shiftController.animateTo (
        nextShift,
        duration: Duration (
          milliseconds: smooth ? 200 : 100
        ),
        curve: Curves.easeOutCubic
      );

    }


    useEffect (() {

      void onFocusChange () {

        final FocusNode? nextFocus = FocusManager.instance.primaryFocus;


        bool isOwnField (FocusNode? node) {

          if ((node == null) || (node is FocusScopeNode)) {

            return false;

          }


          final BuildContext? nodeContext = node.context;


          if ((nodeContext == null) || (!nodeContext.mounted)) {

            return false;

          }


          bool isInsideThisShift = false;


          nodeContext.visitAncestorElements ((Element ancestor) {

            if (ancestor == context) {

              isInsideThisShift = true;

              return false;

            }

            return true;

          });


          if (!isInsideThisShift) {

            return false;

          }


          return ((nodeContext.widget is EditableText) || (nodeContext.findAncestorWidgetOfExactType <EditableText> () != null));

        }


        final bool isNextField = isOwnField (nextFocus);
        final bool isPrevField = activeNode.value != null;
        final bool isSwitchingFields = isPrevField && isNextField && (activeNode.value != nextFocus);


        activeNode.value = isNextField
          ? nextFocus
          : null;


        if (isNextField) {

          fallbackResetTimer.value?.cancel ();
          fallbackResetTimer.value = null;


          captureFieldPosition (nextFocus);


          WidgetsBinding.instance.addPostFrameCallback ((_) {

            if (context.mounted) {

              updateShift (
                smooth: isSwitchingFields
              );

            }

          });

        }

        else {

          fallbackResetTimer.value?.cancel ();

          fallbackResetTimer.value = Timer (
            const Duration (
              milliseconds: 450
            ),
            () {

              if (!context.mounted) {

                return;

              }


              final double currentInset = MediaQuery.viewInsetsOf (context).bottom;


              if ((activeNode.value == null) && (currentInset <= 0)) {

                resetToZero (
                  smooth: true
                );

              }

            }
          );

        }

      }


      FocusManager.instance.addListener (onFocusChange);


      return () {

        fallbackResetTimer.value?.cancel ();

        FocusManager.instance.removeListener (onFocusChange);

      };

    }, []);


    final double bottomInset = MediaQuery.viewInsetsOf (context).bottom;


    useEffect (() {

      updateShift (
        smooth: false
      );


      return null;

    }, [bottomInset]);


    return (

      AnimatedBuilder (
        animation: shiftController,
        builder: (BuildContext context, Widget? child) {
          return (
            Stack (
              children: [
                Transform.translate (
                  offset: Offset (0, shiftController.value),
                  child: child
                ),
                if (hasStatusBarDarkening && (shiftController.value < 0)) (
                  const Positioned (
                    top: 0,
                    left: 0,
                    right: 0,
                    child: IgnorePointer (
                      child: StatusBarDarkening ()
                    )
                  )
                )
              ]
            )
          );
        },
        child: child
      )

    );

  }

}