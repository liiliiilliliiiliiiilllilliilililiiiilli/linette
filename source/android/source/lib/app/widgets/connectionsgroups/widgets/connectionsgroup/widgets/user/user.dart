// Connections groups global widget - Connections group - User

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/hooks/useconnectionsgroupschoose/useconnectionsgroupschoose.dart';
import 'package:linette/app/pages/saved/saved.dart';
import 'package:linette/app/pages/results/results.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'package:linette/app/widgets/choosebox/choosebox.dart';
import 'widgets/credentials/credentials.dart';
import 'widgets/stats/stats.dart';



class User extends HookConsumerWidget {

  final String ava;
  final String name;
  final String subscribers;
  final int groupIndex;
  final int connectionCount;


  const User ({
    super.key,
    required this.ava,
    required this.name,
    required this.subscribers,
    required this.groupIndex,
    required this.connectionCount
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionsGroupsChoose choose = ConnectionsGroupsChooseScope.of (context);


    useListenable (choose);


    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      if (choose.isChoosing) {

        choose.toggleUser (groupIndex, connectionCount);

      }

      else if (ModalRoute.of(context)?.settings.name == SavedPage.address) {

        context.methods.freeze (ref);

        context.methods.navigateTo (context, ResultsPage.address);

      }

    }


    void onLongPress () {

      if (!choose.isChoosing) {

        choose.toggleChoosing ();

        choose.toggleUser (groupIndex, connectionCount);

      }

    }


    return (

      Presser (
        onPress: onPress,
        onLongPress: onLongPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.975,
          child: Row (
            children: [
              ChooseBox (
                isVisible: choose.isChoosing,
                isSelected: choose.isUserFullyChosen (groupIndex, connectionCount)
              ),
              Expanded (
                child: Container (
                  padding: const EdgeInsets.only (
                    left: 16 + 4,
                    top: 14,
                    right: 16 + 4,
                    bottom: 14
                  ),
                  decoration: BoxDecoration (
                    border: Border.all (
                      width: 2,
                      color: context.colors.connectionUserBorder
                    ),
                    borderRadius: BorderRadius.circular (16),
                    color: context.colors.connectionUserBack
                  ),
                  child: Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Credentials (
                        ava: ava,
                        name: name
                      ),
                      Stats (
                        subscribers: subscribers,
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