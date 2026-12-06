// Results page - Body - Main - Connections groups

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'widgets/connectionsgroup/connectionsgroup.dart';



class ConnectionGroups extends HookConsumerWidget {

  final ScrollController scrollController;
  final List <ConnectionsGroup> groups;


  const ConnectionGroups ({
    super.key,
    required this.scrollController,
    required this.groups
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    return (

      Stack (
        fit: StackFit.expand,
        children: [
          SingleChildScrollView (
            controller: scrollController,
            scrollDirection: Axis.vertical,
            padding: const EdgeInsets.only (
              top: 14,
              left: 8,
              right: 8,
              bottom: 40 + 7.5 * 2 + 16 * 2
            ),
            child: Column (
              spacing: 16,
              children: groups
            )
          ),
          Positioned (
            height: 14,
            top: -1,
            left: 0,
            right: 0,
            child: IgnorePointer (
              child: Container (
                decoration: BoxDecoration (
                  gradient: LinearGradient (
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      context.colors.bodyBack,
                      context.colors.bodyBack.withAlpha (0)
                    ]
                  )
                )
              )
            )
          ),
          Positioned (
            height: 14,
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer (
              child: Container (
                decoration: BoxDecoration (
                  gradient: LinearGradient (
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      context.colors.bodyBack,
                      context.colors.bodyBack.withAlpha (0)
                    ]
                  )
                )
              )
            )
          )
        ]
      )

    );

  }

}