// Connections group own global widget

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/connectionsgroupschoose/connectionsgroupschoose.dart';
import 'widgets/action/action.dart';
import 'widgets/connection/connection.dart';



class ConnectionsGroupOwn extends HookWidget {

  final ScrollController scrollController;
  final List <Connection> connections;
  final Widget? headerScrolling;
  final Widget? headerPinned;
  final double pinnedHeight;
  final double pinnedTopPadding;
  final bool isChooseEnabled;


  const ConnectionsGroupOwn ({
    super.key,
    required this.scrollController,
    required this.connections,
    this.headerScrolling,
    this.headerPinned,
    this.pinnedHeight = 88 + 8,
    this.pinnedTopPadding = 12,
    this.isChooseEnabled = false
  });


  @override Widget build (BuildContext context) {

    const double shadowHeight = 14;

    const double maxContentWidth = 560;


    final ConnectionsGroupsChoose choose = useConnectionsGroupsChoose (
      connections.length,
      isEnabled: isChooseEnabled
    );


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

      PopScope (
        canPop: !choose.isChoosing,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          choose.finish ();
        },
        child: ConnectionsGroupsChooseScope (
          choose: choose,
          child: Stack (
            fit: StackFit.expand,
            children: [
              CustomScrollView (
                controller: scrollController,
                slivers: [
                  const SliverToBoxAdapter (
                    child: SizedBox (
                      height: 20
                    )
                  ),
                  if (headerScrolling != null) (
                    SliverToBoxAdapter (
                      child: headerScrolling
                    )
                  ),
                  if (headerPinned != null) (
                    SliverPersistentHeader (
                      pinned: true,
                      delegate: _PinnedHeaderDelegate (
                        height: pinnedTopPadding + pinnedHeight + shadowHeight,
                        child: Column (
                          children: [
                            Container (
                              padding: EdgeInsets.only (
                                top: pinnedTopPadding
                              ),
                              color: context.colors.bodyBack,
                              child: headerPinned
                            ),
                            Container (
                              height: shadowHeight,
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
                          ]
                        )
                      )
                    )
                  ),
                  SliverPadding (
                    padding: const EdgeInsets.symmetric (
                      horizontal: 8
                    ),
                    sliver: SliverToBoxAdapter (
                      child: Center (
                        child: ConstrainedBox (
                          constraints: const BoxConstraints (
                            maxWidth: maxContentWidth
                          ),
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
                                    groupIndex: 0,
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
                                      context.texts.pagePublishedBodyConnectionsGroupOwnAction (connections.length - connectionsAmountToShow.value),
                                      onPress: onPressAction
                                    )
                                  )
                                )
                              ]
                            )
                          )
                        )
                      )
                    )
                  ),
                  const SliverToBoxAdapter (
                    child: SizedBox (
                      height: 40 + 7.5 * 2 + 16 * 2
                    )
                  )
                ]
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
        )
      )

    );

  }

}



class _PinnedHeaderDelegate extends SliverPersistentHeaderDelegate {

  final double height;
  final Widget child;


  _PinnedHeaderDelegate ({
    required this.height,
    required this.child
  });


  @override double get maxExtent => height;


  @override double get minExtent => height;


  @override Widget build (BuildContext context, double shrinkOffset, bool overlapsContent) {

    return (

      SizedBox (
        height: height,
        child: child
      )

    );

  }


  @override bool shouldRebuild (covariant _PinnedHeaderDelegate oldDelegate) {

    return (

      (oldDelegate.height != height) ||
      (oldDelegate.child != child)

    );

  }

}