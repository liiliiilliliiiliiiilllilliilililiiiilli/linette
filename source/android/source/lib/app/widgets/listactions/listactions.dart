// List actions global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/connectionsgroupschoose/connectionsgroupschoose.dart';
import 'package:linette/app/windows/confirmationpublishedconnectionsdelition/confirmationpublishedconnectionsdelition.dart';
import 'package:linette/app/windows/confirmationsavedconnectionsdelition/confirmationsavedconnectionsdelition.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/color/color.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';
import 'models/type/type.dart';



class ListActions extends HookWidget {

  final ListActionsType type;


  const ListActions ({
    super.key,
    required this.type
  });


  @override Widget build (BuildContext context) {

    final ConnectionsGroupsChoose choose = ConnectionsGroupsChooseScope.of (context);


    useListenable (choose);


    void onPresLeft () {

      choose.toggleChoosing ();

    }


    Future <void> onPressRight () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      bool isConfirmed = false;


      void onConfirm () {

        isConfirmed = true;

      }


      final Widget window = switch (type) {

        ListActionsType.saved => ConfirmationSavedConnectionsDelitionWindow (
          chooseCount: choose.deletionCount,
          onConfirm: onConfirm
        ),
        ListActionsType.published => ConfirmationPublishedConnectionsDelitionWindow (
          chooseCount: choose.deletionCount,
          onConfirm: onConfirm
        )

      };


      await context.methods.openWindow (
        context,
        container,
        window: window
      );


      if (!isConfirmed || !context.mounted) {

        return;

      }


      choose.finish ();

    }


    final String textLeft;
    final String textRight;
    final String iconLeft;
    final String iconRight;


    switch ((type, choose.isChoosing)) {

      case (ListActionsType.saved, false):

        textLeft = context.texts.pageSavedBodyListActionLeft;
        textRight = context.texts.pageSavedBodyListActionRight;
        iconLeft = context.icons.connectionsListActionLeftNotActive;
        iconRight = context.icons.connectionsListActionRight;

        break;

      case (ListActionsType.saved, true):

        textLeft = context.texts.pageSavedBodyListActionLeftActive;
        textRight = context.texts.pageSavedBodyListActionRightActive (choose.count);
        iconLeft = context.icons.connectionsListActionLeftActive;
        iconRight = context.icons.connectionsListActionRight;

        break;

      case (ListActionsType.published, false):

        textLeft = context.texts.pagePublishedBodyListActionLeft;
        textRight = context.texts.pagePublishedBodyListActionRight;
        iconLeft = context.icons.connectionsListActionLeftNotActive;
        iconRight = context.icons.connectionsListActionRight;

        break;

      case (ListActionsType.published, true):

        textLeft = context.texts.pagePublishedBodyListActionLeftActive;
        textRight = context.texts.pagePublishedBodyListActionRightActive (choose.count);
        iconLeft = context.icons.connectionsListActionLeftActive;
        iconRight = context.icons.connectionsListActionRight;

        break;

    }


    final bool targetRightVisible = (!choose.isChoosing || (choose.count > 0));


    final AnimationController rightVisibility = useAnimationController (
      duration: const Duration (
        milliseconds: 150
      ),
      reverseDuration: const Duration (
        milliseconds: 150
      ),
      initialValue: 0
    );


    final ValueNotifier <String> shownRightText = useState (textRight);

    final ObjectRef <int> rightRequest = useRef (0);


    useEffect (() {

      rightRequest.value += 1;


      final int myRequest = rightRequest.value;


      () async {

        if (!targetRightVisible) {

          await rightVisibility.reverse ();


          if (!context.mounted || (rightRequest.value != myRequest)) {

            return;

          }


          shownRightText.value = textRight;


          return;

        }


        if (rightVisibility.status == AnimationStatus.reverse) {

          await rightVisibility.reverse ();


          if (!context.mounted || (rightRequest.value != myRequest)) {

            return;

          }

        }


        if (rightVisibility.isDismissed) {

          shownRightText.value = textRight;

          await rightVisibility.forward ();


          return;

        }


        shownRightText.value = textRight;

      } ();


      return null;

    }, [targetRightVisible, textRight]);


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
                colorAccent: TextButtonColor.secondary,
                textLeft,
                onPress: onPresLeft,
                icons: TextButtonIcons (
                  left: TextButtonIcon (
                    iconLeft,
                    size: 15.5
                  )
                )
              ),
              AnimatedBuilder (
                animation: rightVisibility,
                child: TextButtonComponent (
                  shownRightText.value,
                  onPress: onPressRight,
                  icons: TextButtonIcons (
                    left: TextButtonIcon (
                      iconRight,
                      size: 15.5
                    )
                  )
                ),
                builder: (BuildContext context, Widget? child) {
                  return (
                    IgnorePointer (
                      ignoring: rightVisibility.value < 1,
                      child: FadeTransition (
                        opacity: rightVisibility,
                        child: child
                      )
                    )
                  );
                }
              )
            ]
          )
        )
      )

    );

  }

}