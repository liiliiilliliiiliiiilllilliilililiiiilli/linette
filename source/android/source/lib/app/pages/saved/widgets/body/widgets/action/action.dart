// Saved page - Body - Action

import 'package:flutter/material.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';



class ActionComponent extends StatelessWidget {

  const ActionComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onPress () {

      return;

    }


    return (

      TextButtonComponent (
        context.texts.pageSavedBodyAction,
        onPress: onPress,
        icons: TextButtonIcons (
          right: TextButtonIcon (
            context.icons.buttonAppBarBack,
            size: 12.5
          )
        )
      )

    );

  }

}