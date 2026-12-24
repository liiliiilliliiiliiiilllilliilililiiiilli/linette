// Connections groups global widget - Connections group

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/connectionsgroupschoose/connectionsgroupschoose.dart';
import 'widgets/action/action.dart';
import 'widgets/connection/connection.dart';
import 'widgets/user/user.dart';



class ConnectionsGroup extends HookWidget {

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


  @override Widget build (BuildContext context) {

    final ConnectionsGroupsChoose choose = ConnectionsGroupsChooseScope.of (context);


    useListenable (choose);


    final int initialConnectionsAmount = (connections.length == 4)
      ? 4
      : 3;


    final ValueNotifier <int> connectionsAmountToShow = useState (initialConnectionsAmount);


    void onPressAction () {

      connectionsAmountToShow.value += ((connections.length - connectionsAmountToShow.value) == 4)
        ? 4
        : 3;

    }


    final List <Connection> visibleConnections = connections.take(connectionsAmountToShow.value).toList();


    final ValueNotifier <double> delayedPaddingRight = useState (choose.isChoosing ? 0 : 16);


    final ObjectRef <bool> paddingInitialized = useRef (false);


    useEffect (() {

      if (!paddingInitialized.value) {

        paddingInitialized.value = true;


        return null;

      }


      final Timer timer = Timer (const Duration (milliseconds: 150), () {

        delayedPaddingRight.value = choose.isChoosing
          ? 0
          : 16;

      });


      return () => timer.cancel ();

    }, [choose.isChoosing]);


    return (

      Column (
        spacing: 12,
        children: [
          User (
            ava: userAva,
            name: userName,
            subscribers: userSubscribers,
            groupIndex: ConnectionsGroupIndex.of (context),
            connectionCount: connections.length
          ),
          AnimatedPadding (
            duration: const Duration (
              milliseconds: 200
            ),
            padding: EdgeInsets.only (
              right: delayedPaddingRight.value
            ),
            curve: Curves.easeOut,
            child: AnimatedSize (
              duration: const Duration (
                milliseconds: 300
              ),
              curve: Curves.easeInOutCubic,
              alignment: Alignment.topCenter,
              clipBehavior: Clip.hardEdge,
              child: Column (
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 8,
                children: [
                  for (int index = 0; index < visibleConnections.length; index++) (
                    ConnectionsGroupsChooseTarget (
                      groupIndex: ConnectionsGroupIndex.of (context),
                      connectionIndex: index,
                      child: (index < initialConnectionsAmount) ? (
                        visibleConnections [index]
                      ) : (
                        TweenAnimationBuilder <double> (
                          key: ValueKey (index),
                          duration: const Duration (
                            milliseconds: 350
                          ),
                          tween: Tween (
                            begin: 0,
                            end: 1
                          ),
                          curve: Curves.easeOut,
                          builder: (BuildContext context, double value, Widget? child) {
                            return (
                              Opacity (
                                opacity: value,
                                child: child
                              )
                            );
                          },
                          child: visibleConnections [index]
                        )
                      )
                    )
                  ),
                  if (connections.length > connectionsAmountToShow.value) (
                    Padding (
                      key: const ValueKey ('action'),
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
          )
        ]
      )

    );

  }

}