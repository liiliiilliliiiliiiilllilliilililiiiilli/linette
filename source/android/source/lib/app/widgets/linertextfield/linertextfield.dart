// Liner text field global widget

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/textfield/textfield.dart';
import 'package:linette/app/widgets/textfield/models/icon/icon.dart';
import 'widgets/filteroptions/filteroptions.dart';
import 'widgets/scope/scope.dart';



class LinerTextField extends HookWidget {

  final String hint;
  final bool isIconFirstVisible;
  final bool isIconFirstActive;
  final bool isIconSecondActive;
  final void Function ()? iconFirstOnPress;
  final void Function ()? iconSecondOnPress;
  final void Function (bool isActive)? onActiveChanged;
  final double? maxWidth;
  final FilterOptions filterOptions;


  const LinerTextField (
    this.hint, {
    super.key,
    this.isIconFirstVisible = false,
    this.isIconFirstActive = false,
    this.isIconSecondActive = false,
    this.iconFirstOnPress,
    this.iconSecondOnPress,
    this.onActiveChanged,
    this.maxWidth,
    required this.filterOptions
  });


  @override Widget build (BuildContext context) {

    final LayerLink layerLink = useMemoized (LayerLink.new);

    final OverlayPortalController filterOptionsController = useMemoized (OverlayPortalController.new);

    final FocusNode focusNode = useFocusNode ();

    final ValueNotifier <bool> isMenuOpen = useState (false);

    final ObjectRef <bool> hadFocusBeforeMenu = useRef (false);


    final AnimationController fadeController = useAnimationController (
      duration: const Duration (milliseconds: 128),
      reverseDuration: const Duration (milliseconds: 128)
    );


    final CurvedAnimation fadeAnimation = useMemoized (() {

      return CurvedAnimation (
        parent: fadeController,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn
      );

    }, [fadeController]);


    useEffect (() {

      return () => fadeAnimation.dispose ();

    }, [fadeAnimation]);


    final ObjectRef <Timer?> showDelayTimer = useRef (null);


    useEffect (() {

      return () {

        showDelayTimer.value?.cancel ();

        showDelayTimer.value = null;

      };

    }, []);


    final void Function () updateVisibility = useCallback (() {

      final bool shouldShow = (focusNode.hasFocus || isMenuOpen.value);


      onActiveChanged?.call (shouldShow);


      if (shouldShow) {

        if (!filterOptionsController.isShowing) {

          filterOptionsController.show ();

        }


        if (fadeController.value > 0) {

          if (!fadeController.isForwardOrCompleted) {

            fadeController.forward ();

          }


          return;

        }


        if (showDelayTimer.value != null) {

          return;

        }


        showDelayTimer.value = Timer (const Duration (milliseconds: 25), () {

          showDelayTimer.value = null;


          if (!context.mounted) {

            return;

          }


          if (focusNode.hasFocus || isMenuOpen.value) {

            fadeController.forward ();

          }

        });

      }

      else {

        showDelayTimer.value?.cancel ();

        showDelayTimer.value = null;


        if (!filterOptionsController.isShowing) {

          return;

        }

        if (fadeController.status == AnimationStatus.reverse) {

          return;

        }


        fadeController.reverse().then((_) {

          if (!context.mounted) {

            return;

          }


          if (!focusNode.hasFocus && !isMenuOpen.value) {

            filterOptionsController.hide ();

          }

        });

      }

    }, [focusNode, isMenuOpen, filterOptionsController, fadeController, showDelayTimer, onActiveChanged]);


    final void Function () onMenuOpen = useCallback (() {

      hadFocusBeforeMenu.value = focusNode.hasFocus;

      isMenuOpen.value = true;

      updateVisibility ();

    }, [focusNode, isMenuOpen, hadFocusBeforeMenu, updateVisibility]);


    final void Function () onMenuClose = useCallback (() {

      if (!context.mounted) {

        return;

      }


      isMenuOpen.value = false;


      if (hadFocusBeforeMenu.value) {

        focusNode.requestFocus ();

      }


      WidgetsBinding.instance.addPostFrameCallback ((_) {

        if (context.mounted) {

          updateVisibility ();

        }

      });

    }, [focusNode, isMenuOpen, hadFocusBeforeMenu, updateVisibility]);


    void onIconSecondPress () async {

      focusNode.unfocus ();


      await Future.delayed (const Duration (milliseconds: 150));


      if (!context.mounted) {

        return;

      }


      iconSecondOnPress?.call ();

    }


    useEffect (() {

      void onFocusChanged () {

        updateVisibility ();

      }


      focusNode.addListener (onFocusChanged);


      return () => focusNode.removeListener (onFocusChanged);

    }, [focusNode, updateVisibility]);


    return (

      OverlayPortal (
        controller: filterOptionsController,
        overlayChildBuilder: (BuildContext overlayContext) {
          return (
            CompositedTransformFollower (
              offset: const Offset (0, 8),
              link: layerLink,
              showWhenUnlinked: false,
              targetAnchor: Alignment.bottomLeft,
              followerAnchor: Alignment.topLeft,
              child: Align (
                alignment: Alignment.topLeft,
                child: AnimatedBuilder (
                  animation: fadeController,
                  builder: (BuildContext context, Widget? child) {
                    final bool ignoring = ((fadeController.status == AnimationStatus.reverse) || fadeController.isDismissed);
                    return (
                      IgnorePointer (
                        ignoring: ignoring,
                        child: FadeTransition (
                          opacity: fadeAnimation,
                          child: child
                        )
                      )
                    );
                  },
                  child: TapRegion (
                    groupId: EditableText,
                    child: Container (
                      width: double.infinity,
                      decoration: BoxDecoration (
                        border: Border.symmetric (
                          horizontal: BorderSide (
                            width: 2,
                            color: context.colors.filterOptionsBorder
                          )
                        ),
                        color: context.colors.filterOptionsBack,
                        boxShadow: [
                          BoxShadow (
                            blurRadius: 12,
                            spreadRadius: 5,
                            offset: const Offset (0, 10),
                            color: context.colors.windowShadow
                          )
                        ]
                      ),
                      child: Scope (
                        onMenuOpen: onMenuOpen,
                        onMenuClose: onMenuClose,
                        child: filterOptions
                      )
                    )
                  )
                )
              )
            )
          );
        },
        child: CompositedTransformTarget (
          link: layerLink,
          child: Stack (
            children: [
              Transform.translate (
                offset: const Offset (0, 19.5),
                child: Container (
                  width: double.infinity,
                  height: 2,
                  color: context.colors.line
                )
              ),
              Center (
                child: ConstrainedBox (
                  constraints: BoxConstraints (
                    maxWidth: (maxWidth ?? double.infinity)
                  ),
                  child: Padding (
                    padding: const EdgeInsets.symmetric (
                      horizontal: 8 * 4
                    ),
                    child: Container (
                      padding: const EdgeInsets.symmetric (
                        horizontal: 6
                      ),
                      color: context.colors.bodyBack,
                      child: TextFieldComponent (
                        hint,
                        focusNode: focusNode,
                        iconFirst: TextFieldIcon (
                          context.icons.textFieldActionFilter,
                          isActive: isIconFirstActive,
                          onPress: iconFirstOnPress
                        ),
                        isIconFirstVisible: isIconFirstVisible,
                        iconSecond: TextFieldIcon (
                          context.icons.textFieldActionSearch,
                          size: 15,
                          onPress: onIconSecondPress
                        ),
                        paddingHorizontal: 13.25,
                        paddingVertical: 13.25
                      )
                    )
                  )
                )
              )
            ]
          )
        )
      )

    );

  }

}