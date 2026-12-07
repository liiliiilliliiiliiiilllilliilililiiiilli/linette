// Saved page - Body - Main - List actions

import 'package:flutter/material.dart';
// import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';



class ListActions extends StatelessWidget {

  const ListActions ({
    super.key
  });


  @override Widget build (BuildContext context) {

    onPresLeft () {

      return;

    }


    onPresRight () {

      return;

    }


    return (

      Padding (
        padding: const EdgeInsets.symmetric (
          horizontal: 8
        ),
        child: Row (
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButtonComponent (
              context.texts.pageSavedBodyListActionLeft,
              // context.texts.pageSavedBodyListActionLeftActive,
              onPress: onPresLeft,
              // color: context.colors.listActionLeft,
              icons: TextButtonIcons (
                left: TextButtonIcon (
                  context.icons.savedConnectionsListActionLeft
                  // context.icons.savedConnectionsListActionLeftActive
                )
              )
            ),
            TextButtonComponent (
              context.texts.pageSavedBodyListActionRight,
              onPress: onPresRight,
              // color: context.colors.listActionRight,
              icons: TextButtonIcons (
                left: TextButtonIcon (
                  context.icons.savedConnectionsListActionRight
                )
              )
            )
          ]
        )
      )

    );

  }

}