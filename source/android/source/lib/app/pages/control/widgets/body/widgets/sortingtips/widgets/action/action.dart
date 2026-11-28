// Control page - Body - Sorting tips - Action

import 'package:flutter/material.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';



class ActionTipComponent extends StatelessWidget {

  const ActionTipComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onPress () {

      return;

    }


    return (

      Padding (
        padding: const EdgeInsets.only (
          bottom: 16 * 2
        ),
        child: Transform.translate (
          offset: const Offset ((15.5 + 8) / 2, 0),
          child: TextButtonComponent (
            onPress: onPress,
            text: context.texts.pageControlBodySortingTipsAction,
            icons: TextButtonIcons (
              right: TextButtonIcon (
                context.icons.buttonTurnOnPlatform,
                size: 15.5
              )
            )
          )
        )
      )

    );

  }

}