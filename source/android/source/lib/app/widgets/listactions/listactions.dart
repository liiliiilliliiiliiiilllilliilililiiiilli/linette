// List actions global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/useconnectionsgroupschoose/useconnectionsgroupschoose.dart';
import 'package:linette/app/windows/confirmationconnectionsdelition/confirmationconnectionsdelition.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';
import 'package:linette/app/widgets/textbutton/models/color/color.dart';



class ListActions extends HookWidget {

  const ListActions ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ConnectionsGroupsChoose choose = ConnectionsGroupsChooseScope.of (context);


    useListenable (choose);


    void onPresLeft () {

      choose.toggleChoosing ();

    }


    Future <void> onPressRight () async {

      final BuildContext contextRoot = Navigator.of (context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      bool isConfirmed = false;


      await context.methods.openWindow (
        context,
        container,
        window: ConfirmationConnectionsDelitionWindow (
          chooseCount: choose.deletionCount,
          onConfirm: () {
            isConfirmed = true;
          }
        )
      );


      if (!isConfirmed || !context.mounted) {

        return;

      }


      choose.finish ();

    }


    final String textLeft;
    final String textRight;
    final String iconLeft;


    switch (choose.isChoosing) {

      case false:

        textLeft = context.texts.pageSavedBodyListActionLeft;
        iconLeft = context.icons.savedConnectionsListActionLeft;
        textRight = context.texts.pageSavedBodyListActionRight;

        break;

      case true:

        textLeft = context.texts.pageSavedBodyListActionLeftActive;
        iconLeft = context.icons.savedConnectionsListActionLeftActive;
        textRight = context.texts.pageSavedBodyListActionRightActive (choose.count);

        break;

    }


    return (

      Padding (
        padding: const EdgeInsets.symmetric (
          horizontal: 8 * 3
        ),
        child: SizedBox (
          height: 40,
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
              if (!choose.isChoosing || (choose.count > 0)) (
                TextButtonComponent (
                  textRight,
                  onPress: onPressRight,
                  icons: TextButtonIcons (
                    left: TextButtonIcon (
                      context.icons.savedConnectionsListActionRight,
                      size: 15.5
                    )
                  )
                )
              )
            ]
          )
        )
      )

    );

  }

}