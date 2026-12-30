// Window global widget - Body - Switch title

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/switch/switch.dart';



class SwitchTitle extends HookWidget {

  final String text;
  final bool switchValue;
  final void Function () onPress;


  const SwitchTitle (
    this.text, {
    super.key,
    required this.switchValue,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    return (

      Row (
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 12,
        children: [
          Expanded (
            child: Text (
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle (
                fontWeight: FontWeight.w600,
                fontSize: 17,
                color: context.colors.windowBodyTitle
              )
            )
          ),
          SwitchComponent (
            value: switchValue,
            onChanged: (change) => onPress ()
          )
        ]
      )

    );

  }

}