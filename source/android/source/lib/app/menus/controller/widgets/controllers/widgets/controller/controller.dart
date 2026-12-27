// Controller menu - Controllers - Controller

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'package:linette/app/widgets/switch/switch.dart';



class Controller extends HookWidget {

  final String text;
  final bool switchValue;
  final void Function () onPressText;
  final void Function () onPressSwitch;


  const Controller (
    this.text, {
    super.key,
    required this.switchValue,
    required this.onPressText,
    required this.onPressSwitch
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    return (

      Row (
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded (
            child: Presser (
              onPress: onPressText,
              isPressed: isPressed,
              child: PresserAnimator (
                isPressed: isPressed,
                scaleRate: 0.975,
                child: Padding (
                  padding: const EdgeInsets.only (
                    top: 8,
                    right: 12,
                    bottom: 8
                  ),
                  child: Row (
                    spacing: 12,
                    children: [
                      SvgPicture.asset (
                        context.icons.menuControllerControllerLeft,
                        width: 17,
                        height: 17,
                        colorFilter: ColorFilter.mode (
                          context.colors.windowBodyTextIcon,
                          BlendMode.srcIn
                        )
                      ),
                      Flexible (
                        child: Text (
                          text,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle (
                            fontWeight: FontWeight.w500,
                            fontSize: 15.5,
                            color: context.colors.windowBodyText
                          )
                        )
                      )
                    ]
                  )
                )
              )
            )
          ),
          Row (
            spacing: 12,
            children: [
              Container (
                width: 2,
                height: 12.5,
                decoration: BoxDecoration (
                  borderRadius: BorderRadius.circular (100),
                  color: context.colors.windowBodySeparator
                )
              ),
              SwitchComponent (
                value: switchValue,
                onChanged: (change) => onPressSwitch ()
              )
            ]
          )
        ]
      )

    );

  }

}