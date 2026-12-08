// Connections groups global widget - Connections group - User

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/hooks/useconnectionsgroupschoose/useconnectionsgroupschoose.dart';
import 'package:linette/app/widgets/choosebox/choosebox.dart';
import 'widgets/credentials/credentials.dart';
import 'widgets/stats/stats.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class User extends HookWidget {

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


  @override Widget build (BuildContext context) {

    final ConnectionsGroupsChoose choose = ConnectionsGroupsChooseScope.of (context);


    useListenable (choose);


    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      if (choose.isChoosing) {

        choose.toggleUser (groupIndex, connectionCount);

      }

    }


    return (

      Presser (
        onPress: onPress,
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