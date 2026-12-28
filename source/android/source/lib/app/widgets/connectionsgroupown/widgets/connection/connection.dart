// Connections group own global widget - Connections group - Connection

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/connectionsgroupschoose/connectionsgroupschoose.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/menus/actions/actions.dart';
import 'package:linette/app/menus/actions/widgets/action/action.dart';
import 'package:linette/app/widgets/choosebox/choosebox.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'widgets/credentials/credentials.dart';
import 'widgets/stats/stats.dart';
import 'widgets/stats/models/quality/quality.dart';



class Connection extends HookConsumerWidget {

  final String flag;
  final String country;
  final String parameters;
  final Quality firstParameterQuality;
  final String price;


  const Connection ({
    super.key,
    required this.flag,
    required this.country,
    required this.parameters,
    required this.firstParameterQuality,
    required this.price
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> isPressed = useState (false);


    final ConnectionsGroupsChoose choose = ConnectionsGroupsChooseScope.of (context);

    final ConnectionsGroupsChooseTarget target = ConnectionsGroupsChooseTarget.of (context);


    final bool isNested = (context.dependOnInheritedWidgetOfExactType <ConnectionsGroupIndex> () != null);


    useListenable (choose);


    void onPress () {

      if (choose.isChoosing) {

        choose.toggleConnection (target.groupIndex, target.connectionIndex);

      }

      else {

        context.methods.freeze (ref);

        context.methods.navigateBackUntil (context, HomePage.address);

      }

    }


    Future <void> onPressChoice ({void Function ()? callback}) async {

      await Future.delayed (const Duration (milliseconds: 80));


      if (context.mounted) {

        context.methods.navigateBack (context);

      }


      await Future.delayed (const Duration (milliseconds: 120));


      callback?.call ();

    }


    Future <void> openActionMenu (Offset point) async {

      await context.methods.openMenu (
        context,
        ref,
        menu: ActionsMenu ([
          ActionsMenuAction (
            context.texts.menuActionsConnection_1,
            onPress: () => onPressChoice (
              callback: () {
                context.methods.freeze (ref);
                context.methods.navigateBackUntil (context, HomePage.address);
              }
            )
          ),
          ActionsMenuAction (
            context.texts.menuActionsConnection_2,
            onPress: () => onPressChoice (
              callback: () {
                context.methods.freeze (ref);
              }
            )
          )
        ]),
        offsetStartPoint: Alignment.topRight,
        targetPoint: point,
        adaptDirection: true
      );

    }


    void onLongPress (Offset point) {

      if (choose.isEnabled) {

        if (!choose.isChoosing) {

          choose.toggleChoosing ();

          choose.toggleConnection (target.groupIndex, target.connectionIndex);

        }


        return;

      }


      openActionMenu (point);

    }


    return (

      Presser (
        onPress: onPress,
        onLongPressStart: (LongPressStartDetails details) => onLongPress (details.globalPosition),
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.975,
          child: Row (
            children: [
              Padding (
                padding: isNested
                  ? const EdgeInsets.symmetric (
                      horizontal: 8
                    )
                  : EdgeInsets.zero,
                child: ChooseBox (
                  isVisible: choose.isChoosing,
                  isSelected: choose.isConnectionChosen (
                    group: target.groupIndex,
                    connection: target.connectionIndex
                  )
                )
              ),
              Expanded (
                child: Container (
                  padding: const EdgeInsets.only (
                    left: 16 + 4 - 4,
                    top: 14 - 4,
                    right: 16 + 4 - 4,
                    bottom: 14 - 4
                  ),
                  decoration: BoxDecoration (
                    border: Border.all (
                      width: 2,
                      color: context.colors.connectionBorder
                    ),
                    borderRadius: BorderRadius.circular (16),
                    color: context.colors.connectionBack
                  ),
                  child: Row (
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded (
                        child: Credentials (
                          flag: flag,
                          name: country
                        )
                      ),
                      Stats (
                        parameters: parameters,
                        firstParameterQuality: firstParameterQuality,
                        price: price,
                        isChoosing: choose.isChoosing
                      )
                    ]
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