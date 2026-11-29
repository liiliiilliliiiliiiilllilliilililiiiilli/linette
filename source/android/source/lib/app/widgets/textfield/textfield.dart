// Text field global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class TextFieldComponent extends HookWidget {

  final String hint;
  final bool isPassword;
  final TextEditingController? controller;
  final ValueChanged <String>? onChanged;
  final double? paddingHorizontal;
  final double? paddingVertical;


  const TextFieldComponent (
    this.hint, {
    super.key,
    this.isPassword = false,
    this.controller,
    this.onChanged,
    this.paddingHorizontal,
    this.paddingVertical
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final TextEditingController textFieldController = controller ?? useTextEditingController ();

    final ValueNotifier <bool> obscureText = useState (isPassword);


    void onPress () {

      return;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.99,
          child: Theme (
            data: Theme.of(context).copyWith(
              textSelectionTheme: TextSelectionThemeData (
                cursorColor: context.colors.textFieldCursor,
                selectionColor: context.colors.textFieldCursor.withAlpha (127),
                selectionHandleColor: context.colors.textFieldCursor
              )
            ),
            child: TextField (
              controller: textFieldController,
              onChanged: onChanged,
              obscureText: obscureText.value,
              style: TextStyle (
                fontWeight: FontWeight.w500,
                fontSize: 14,
                height: 1,
                color: context.colors.textFieldText
              ),
              decoration: InputDecoration (
                isDense: true,
                contentPadding: EdgeInsets.symmetric (
                  horizontal: paddingHorizontal ?? 15.5,
                  vertical: paddingVertical ?? 15.5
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
                    width: 2.5,
                    color: context.colors.textFieldBorder
                  ),
                  borderRadius: BorderRadius.circular (12)
                ),
                enabledBorder: OutlineInputBorder (
                  borderSide: BorderSide (
                    width: 2.5,
                    color: context.colors.textFieldBorder
                  ),
                  borderRadius: BorderRadius.circular (12)
                ),
                focusedBorder: OutlineInputBorder (
                  borderSide: BorderSide (
                    width: 2.5,
                    color: context.colors.textFieldBorder
                  ),
                  borderRadius: BorderRadius.circular (12)
                ),
                filled: true,
                fillColor: context.colors.textFieldBack
              )
            )
          )
        )
      )

    );

  }

}