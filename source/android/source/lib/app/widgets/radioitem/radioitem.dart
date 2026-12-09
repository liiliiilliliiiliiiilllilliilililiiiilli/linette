// Radio item global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class RadioItem extends HookWidget {

  final void Function () onPress;
  final bool isChosen;
  final String title;
  final String subtitle;


  const RadioItem ({
    super.key,
    required this.onPress,
    required this.isChosen,
    required this.title,
    required this.subtitle
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final Color colorInsides;
    final Color colorOutsides;


    switch (isChosen) {

      case true:

        colorInsides = context.colors.radioButtonInsidesChosen;
        colorOutsides = context.colors.radioButtonOutsidesChosen;

        break;

      case false:

        colorInsides = context.colors.radioButtonInsidesNotChosen;
        colorOutsides = context.colors.radioButtonOutsidesNotChosen;

        break;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.9675,
          child: Padding (
            padding: const EdgeInsets.all (8),
            child: Row (
              spacing: 15,
              children: [
                AnimatedContainer (
                  duration: const Duration (
                    milliseconds: 150
                  ),
                  curve: Curves.easeOut,
                  decoration: BoxDecoration (
                    shape: BoxShape.circle,
                    border: Border.all (
                      width: 1.5,
                      color: colorOutsides
                    ),
                    color: context.colors.radioButtonBack
                  ),
                  child: Padding (
                    padding: const EdgeInsets.all (2.5),
                    child: AnimatedContainer (
                      duration: const Duration (
                        milliseconds: 150
                      ),
                      curve: Curves.easeOut,
                      width: 11,
                      height: 11,
                      decoration: BoxDecoration (
                        shape: BoxShape.circle,
                        color: colorInsides
                      )
                    )
                  )
                ),
                Column (
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text (
                      title,
                      style: TextStyle (
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: context.colors.windowBodyText
                      )
                    ),
                    Text (
                      subtitle,
                      style: TextStyle (
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: context.colors.windowBodyText
                      )
                    )
                  ]
                )
              ]
            )
          )
        )
      )

    );

  }

}