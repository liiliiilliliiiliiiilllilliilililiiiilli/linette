// Connections groups global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/hooks/connectionsgroupschoose/connectionsgroupschoose.dart';
import 'widgets/connectionsgroup/connectionsgroup.dart';



class ConnectionsGroups extends HookWidget {

  final ScrollController scrollController;
  final List <ConnectionsGroup> groups;
  final Widget? headerScrolling;
  final Widget? headerPinned;
  final double pinnedHeight;
  final double pinnedTopPadding;
  final bool isChooseEnabled;


  const ConnectionsGroups ({
    super.key,
    required this.scrollController,
    required this.groups,
    this.headerScrolling,
    this.headerPinned,
    this.pinnedHeight = 88 + 8,
    this.pinnedTopPadding = 12,
    this.isChooseEnabled = false
  });


  @override Widget build (BuildContext context) {

    const double shadowHeight = 14;

    const double maxContentWidth = 560;


    final int totalCount = groups.fold <int> (0, (int sum, ConnectionsGroup group) {

      return (sum + group.connections.length);

    });


    final ConnectionsGroupsChoose choose = useConnectionsGroupsChoose (
      totalCount,
      isEnabled: isChooseEnabled
    );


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
                    sliver: SliverList (
                      delegate: SliverChildBuilderDelegate (
                        (BuildContext context, int index) {
                          return (
                            Center (
                              child: ConstrainedBox (
                                constraints: const BoxConstraints (
                                  maxWidth: maxContentWidth
                                ),
                                child: Padding (
                                  padding: EdgeInsets.only (
                                    bottom: index == (groups.length - 1)
                                      ? 0
                                      : 16
                                  ),
                                  child: ConnectionsGroupIndex (
                                    groupIndex: index,
                                    child: groups [index]
                                  )
                                )
                              )
                            )
                          );
                        },
                        childCount: groups.length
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