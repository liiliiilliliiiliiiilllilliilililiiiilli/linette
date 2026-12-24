// Text field global widget

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/icon/icon.dart';



class TextFieldComponent extends HookWidget {

  final String hint;
  final FocusNode? focusNode;
  final TextFieldIcon? iconFirst;
  final TextFieldIcon? iconSecond;
  final bool isIconFirstVisible;
  final bool isPassword;
  final String text;
  final TextEditingController? controller;
  final ValueChanged <String>? onChanged;
  final double paddingHorizontal;
  final double paddingVertical;


  const TextFieldComponent (
    this.hint, {
    super.key,
    this.focusNode,
    this.iconFirst,
    this.iconSecond,
    this.isIconFirstVisible = true,
    this.isPassword = false,
    this.text = '',
    this.controller,
    this.onChanged,
    this.paddingHorizontal = 15.5,
    this.paddingVertical = 15.5,
  });


  @override Widget build (BuildContext context) {

    final FocusNode innerFocusNode = useFocusNode ();

    final FocusNode focusNode = this.focusNode ?? innerFocusNode;


    useListenable (focusNode);


    final ValueNotifier <bool> isPressed = useState (false);
    final ValueNotifier <bool> shouldAnimateField = useState (false);
    final ValueNotifier <bool> isPressedIconFirst = useState (false);
    final ValueNotifier <bool> isPressedIconSecond = useState (false);


    final TextEditingController innerController = useTextEditingController (
      text: text
    );

    final TextEditingController textFieldController = controller ?? innerController;

    final ValueNotifier <bool> obscureText = useState (isPassword);


    final ModalRoute <dynamic>? route = ModalRoute.of (context);

    final double bottomInset = MediaQuery.viewInsetsOf(context).bottom;


    final ObjectRef <LocalHistoryEntry?> historyEntry = useRef (null);
    final ObjectRef <bool> isRemovingEntry = useRef (false);
    final ObjectRef <bool> wasKeyboardOpen = useRef (false);


    void removeHistoryEntry () {

      if (historyEntry.value != null) {

        isRemovingEntry.value = true;

        historyEntry.value!.remove ();

        historyEntry.value = null;

        isRemovingEntry.value = false;

      }

    }


    useEffect (() {

      if (focusNode.hasFocus) {

        if ((route != null) && (historyEntry.value == null)) {

          final LocalHistoryEntry entry = LocalHistoryEntry (
            onRemove: () {
              historyEntry.value = null;
              if (!isRemovingEntry.value && focusNode.hasFocus) {
                focusNode.unfocus ();
              }
            }
          );

          historyEntry.value = entry;

          route.addLocalHistoryEntry (entry);

        }

      }

      else {

        removeHistoryEntry ();

      }


      return null;

    }, [focusNode.hasFocus, route]);


    useEffect (() {

      if (bottomInset > 0) {

        wasKeyboardOpen.value = true;

      }

      else if (wasKeyboardOpen.value) {

        if (focusNode.hasFocus) {

          focusNode.unfocus ();

        }

        else {

          wasKeyboardOpen.value = false;

        }

      }


      return null;

    }, [bottomInset]);


    useEffect (() {

      return () => removeHistoryEntry ();

    }, []);


    void onPress () {

      if (!focusNode.hasFocus) {

        focusNode.requestFocus ();

      }

    }


    void onPressIconFirst () {

      if (focusNode.hasFocus) {

        iconFirst?.onPress?.call ();

      }

    }


    void onPressIconSecond () {

      if (focusNode.hasFocus) {

        iconSecond?.onPress?.call ();

      }

    }


    void onTapDown (TapDownDetails details) {

      isPressed.value = true;

      shouldAnimateField.value = !focusNode.hasFocus;

    }


    void onTapUp (TapUpDetails details) {

      isPressed.value = false;

      shouldAnimateField.value = false;

      onPress ();

    }


    void onTapCancel () {

      isPressed.value = false;

      shouldAnimateField.value = false;

    }


    void onPanDown (DragDownDetails details) {

      isPressed.value = true;

      shouldAnimateField.value = !focusNode.hasFocus;

    }


    void onPanCancel () {

      isPressed.value = false;

      shouldAnimateField.value = false;

    }


    void onLongPressCancel () {

      isPressed.value = false;

      shouldAnimateField.value = false;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        onTapDown: onTapDown,
        onTapUp: onTapUp,
        onTapCancel: onTapCancel,
        onPanDown: onPanDown,
        onPanCancel: onPanCancel,
        onLongPressCancel: onLongPressCancel,
        child: PresserAnimator (
          isPressed: shouldAnimateField,
          scaleRate: 0.99,
          child: Theme (
            key: ValueKey (context.colors),
            data: Theme.of(context).copyWith(
              textSelectionTheme: TextSelectionThemeData (
                cursorColor: context.colors.cursor,
                selectionColor: context.colors.selection,
                selectionHandleColor: context.colors.selectionHandle
              )
            ),
            child: TextField (
              focusNode: focusNode,
              controller: textFieldController,
              onChanged: onChanged,
              obscureText: obscureText.value,
              onTapUpOutside: (PointerUpEvent event) {
                focusNode.unfocus ();
              },
              style: TextStyle (
                fontWeight: FontWeight.w500,
                fontSize: 14,
                height: 1,
                color: context.colors.textFieldText
              ),
              decoration: InputDecoration (
                isDense: true,
                contentPadding: EdgeInsets.symmetric (
                  horizontal: paddingHorizontal,
                  vertical: paddingVertical
                ),
                hintText: hint,
                hintStyle: TextStyle (
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  height: 1,
                  color: context.colors.textFieldHint
                ),
                border: OutlineInputBorder (
                  borderSide: BorderSide (
                    width: 2,
                    color: context.colors.textFieldBorder
                  ),
                  borderRadius: BorderRadius.circular (12)
                ),
                enabledBorder: OutlineInputBorder (
                  borderSide: BorderSide (
                    width: 2,
                    color: context.colors.textFieldBorder
                  ),
                  borderRadius: BorderRadius.circular (12)
                ),
                focusedBorder: OutlineInputBorder (
                  borderSide: BorderSide (
                    width: 2,
                    color: context.colors.textFieldBorder
                  ),
                  borderRadius: BorderRadius.circular (12)
                ),
                filled: true,
                fillColor: context.colors.textFieldBack,
                suffixIcon: ((iconFirst != null) || (iconSecond != null)) ? (
                  IgnorePointer (
                    ignoring: !focusNode.hasFocus,
                    child: Padding (
                      padding: EdgeInsets.only (
                        right: paddingHorizontal + 8
                      ),
                      child: Row (
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (iconFirst case final iconFirst?) (
                            IgnorePointer (
                              ignoring: !isIconFirstVisible,
                              child: AnimatedSwitcher (
                                duration: const Duration (
                                  milliseconds: 128
                                ),
                                switchInCurve: Curves.easeOut,
                                switchOutCurve: Curves.easeIn,
                                child: (isIconFirstVisible) ? (
                                  Row (
                                    key: const ValueKey (true),
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Transform.translate (
                                        offset: iconFirst.offset,
                                        child: Transform.rotate (
                                          angle: iconFirst.angle * math.pi / 180,
                                          child: Presser (
                                            onPress: onPressIconFirst,
                                            isPressed: isPressedIconFirst,
                                            child: PresserAnimator (
                                              isPressed: isPressedIconFirst,
                                              scaleRate: 0.9,
                                              child: TweenAnimationBuilder <Color?> (
                                                duration: const Duration (
                                                  milliseconds: 128
                                                ),
                                                tween: ColorTween (
                                                  end: iconFirst.isActive
                                                    ? context.colors.textFieldIconActive
                                                    : context.colors.textFieldIconNotActive
                                                ),
                                                curve: Curves.easeOut,
                                                builder: (BuildContext context, Color? color, Widget? child) {
                                                  return (
                                                    ColorFiltered (
                                                      colorFilter: ColorFilter.mode (
                                                        color ?? context.colors.textFieldIconNotActive,
                                                        BlendMode.srcIn
                                                      ),
                                                      child: child
                                                    )
                                                  );
                                                },
                                                child: SvgPicture.asset (
                                                  iconFirst.asset,
                                                  width: iconFirst.size,
                                                  height: iconFirst.size
                                                )
                                              )
                                            )
                                          )
                                        )
                                      ),
                                      const SizedBox (
                                        width: 16
                                      )
                                    ]
                                  )
                                ) : (
                                  const SizedBox.shrink (
                                    key: ValueKey (false)
                                  )
                                )
                              )
                            )
                          ),
                          if (iconSecond case final iconSecond?) (
                            Transform.translate (
                              offset: iconSecond.offset,
                              child: Transform.rotate (
                                angle: iconSecond.angle * math.pi / 180,
                                child: Presser (
                                  onPress: onPressIconSecond,
                                  isPressed: isPressedIconSecond,
                                  child: PresserAnimator (
                                    isPressed: isPressedIconSecond,
                                    scaleRate: 0.9,
                                    child: SvgPicture.asset (
                                      iconSecond.asset,
                                      width: iconSecond.size,
                                      height: iconSecond.size,
                                      colorFilter: ColorFilter.mode (
                                        context.colors.textFieldIconNotActive,
                                        BlendMode.srcIn
                                      )
                                    )
                                  )
                                )
                              )
                            )
                          )
                        ]
                      )
                    )
                  )
                ) : (
                  null
                ),
                suffixIconConstraints: const BoxConstraints (
                  minWidth: 0,
                  minHeight: 0
                )
              )
            )
          )
        )
      )

    );

  }

}