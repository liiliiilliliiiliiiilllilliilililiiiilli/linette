// Choose menu

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'widgets/choice/choice.dart';
import 'widgets/separator/separator.dart';



class ChooseMenu extends StatelessWidget {

  final List <Choice> choices;


  const ChooseMenu (
    this.choices, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Material (
        color: Colors.transparent,
        child: Container (
          constraints: const BoxConstraints (
            minWidth: 110
          ),
          decoration: BoxDecoration (
            border: Border.all (
              width: 2,
              color: context.colors.windowBodyActionChoiceActivityBorder
            ),
            borderRadius: const BorderRadius.all (Radius.circular (8)),
            color: context.colors.windowBodyActionChoiceActivityBack,
            boxShadow: [
              BoxShadow (
                blurRadius: 12,
                spreadRadius: 5,
                offset: const Offset (0, 10),
                color: context.colors.windowShadow
              )
            ]
          ),
          child: Padding (
            padding: const EdgeInsets.all (14 - 10),
            child: IntrinsicWidth (
              child: Column (
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 14 - 10,
                children: [
                  for (int index = 0; index < choices.length; index ++) ... [
                    choices [index],
                    if (index < choices.length - 1) (
                      const Separator ()
                    )
                  ]
                ]
              )
            )
          )
        )
      )

    );

  }

}