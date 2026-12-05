// Results page - Body - Main - Connections groups - Connections group

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'widgets/user/user.dart';
import 'widgets/connection/connection.dart';
import 'widgets/action/action.dart';



class ConnectionsGroup extends HookConsumerWidget {

  final String userAva;
  final String userName;
  final String userSubscribers;
  final List <Connection> connections;


  const ConnectionsGroup ({
    super.key,
    required this.userAva,
    required this.userName,
    required this.userSubscribers,
    required this.connections
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <int> connectionsAmountToShow = useState (3);


    void onPressAction () {

      connectionsAmountToShow.value += 3;

    }


    return (

      Column (
        spacing: 16,
        children: [
          User (
            ava: userAva,
            name: userName,
            subscribers: userSubscribers
          ),
          Padding (
            padding: const EdgeInsets.symmetric (
              horizontal: 8
            ),
            child: Column (
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 8,
              children: [
                ... connections.take (connectionsAmountToShow.value),
                if (connections.length > connectionsAmountToShow.value) (
                  Padding (
                    padding: const EdgeInsets.only (
                      right: 16
                    ),
                    child: ActionComponent (
                      context.texts.pageResultsBodyConnectionGroupsAction (connections.length - connectionsAmountToShow.value),
                      onPress: onPressAction
                    )
                  )
                )
              ]
            )
          )
        ]
      )

    );

  }

}