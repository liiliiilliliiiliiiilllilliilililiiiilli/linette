// List actions global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';
import 'package:linette/app/widgets/textbutton/models/color/color.dart';



class ListActions extends HookWidget {

  const ListActions ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> chossing = useState (false);

    final ValueNotifier <int> numChooses = useState (14);


    onPresLeft () {

      chossing.value = !chossing.value;

    }


    onPresRight () {

      return;

    }


    final String textLeft;
    final String textRight;
    final String iconLeft;


    switch (chossing.value) {

      case false:

        textLeft = context.texts.pageSavedBodyListActionLeft;
        iconLeft = context.icons.savedConnectionsListActionLeft;
        textRight = context.texts.pageSavedBodyListActionRight;

        break;

      case true:

        textLeft = context.texts.pageSavedBodyListActionLeftActive;
        iconLeft = context.icons.savedConnectionsListActionLeftActive;
        textRight = context.texts.pageSavedBodyListActionRightActive (numChooses.value);

        break;

    }


    return (

      Padding (
        padding: const EdgeInsets.symmetric (
          horizontal: 8 * 3
        ),
        child: Row (
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButtonComponent (
              colorAccent: TextButtonColor.grey,
              textLeft,
              onPress: onPresLeft,
              icons: TextButtonIcons (
                left: TextButtonIcon (
                  iconLeft,
                  size: 15.5
                )
              )
            ),
            TextButtonComponent (
              textRight,
              onPress: onPresRight,
              icons: TextButtonIcons (
                left: TextButtonIcon (
                  context.icons.savedConnectionsListActionRight,
                  size: 15.5
                )
              )
            )
          ]
        )
      )

    );

  }

}