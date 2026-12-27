// Actions menu - Action

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class ActionsMenuAction extends HookWidget {

  final String text;
  final void Function () onPress;


  const ActionsMenuAction (
    this.text, {
    super.key,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          child: Padding (
            padding: const EdgeInsets.all (10),
            child: Row (
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 8,
              children: [
                Flexible (
                  child: Text (
                    text,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle (
                      fontWeight: FontWeight.w500,
                      fontSize: 15.5,
                      height: 1,
                      color: context.colors.actionsMenuText
                    )
                  )
                )
              ]
            )
          )
        )
      )

    );

  }

}