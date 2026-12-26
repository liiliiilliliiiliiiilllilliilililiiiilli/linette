// Methods module - Open menu

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/actionsfreeze/actionsfreeze.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';



extension OpenMenuExtension on AppMethods {

  Future <void> openMenu (BuildContext context, WidgetRef ref, {required Widget menu, Alignment targetAnchor = Alignment.bottomRight, Alignment followerAnchor = Alignment.topRight, Alignment offsetStartPoint = Alignment.center, Offset offset = const Offset (0, 10), double screenMargin = 12, Offset? targetPoint, bool adaptDirection = false, void Function ()? callbackBefore}) async {

    final RenderBox? renderBox = context.findRenderObject () as RenderBox?;


    if ((targetPoint == null) && ((renderBox == null) || !renderBox.hasSize)) {

      return;

    }


    final Offset targetOffset = targetPoint ?? renderBox!.localToGlobal (Offset.zero);


    final Size targetSize = (targetPoint != null)
      ? Size.zero
      : renderBox!.size;


    final EdgeInsets safePadding = MediaQuery.paddingOf (context);


    // Горизонтальное направление (по половине экрана, где палец):

    Alignment effectiveFollowerAnchor = followerAnchor;
    Alignment effectiveOffsetStartPoint = offsetStartPoint;


    if ((targetPoint != null) && adaptDirection) {

      final double screenWidth = MediaQuery.sizeOf(context).width;


      final double x = (targetPoint.dx > (screenWidth / 2))
        ? 1
        : -1;


      effectiveFollowerAnchor = Alignment (x, followerAnchor.y);
      effectiveOffsetStartPoint = Alignment (x, offsetStartPoint.y);

    }


    final ActionsFreezeNotifier actionsFreezeNotifier = ref.read (actionsFreezeProvider.notifier);


    actionsFreezeNotifier.freeze ();


    callbackBefore?.call ();


    await Future.delayed (const Duration (milliseconds: 25));


    if (!context.mounted) {

      return;

    }


    await showGeneralDialog (
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: context.colors.menuBarrier,
      transitionDuration: const Duration (
        milliseconds: 125
      ),
      pageBuilder: (BuildContext dialogContext, Animation <double> animation, Animation <double> secondaryAnimation) {
        return (
          CustomSingleChildLayout (
            delegate: MenuPositionDelegate (
              targetOffset: targetOffset,
              targetSize: targetSize,
              targetAnchor: targetAnchor,
              followerAnchor: effectiveFollowerAnchor,
              offset: offset,
              safePadding: safePadding,
              screenMargin: screenMargin
            ),
            child: MenuTransition (
              animation: animation,
              offsetStartPoint: effectiveOffsetStartPoint,
              child: menu
            )
          )
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) => child
    );


    if (!context.mounted) {

      return;

    }


    actionsFreezeNotifier.freeze ();

  }

}



class MenuPositionDelegate extends SingleChildLayoutDelegate {

  final Offset targetOffset;
  final Size targetSize;
  final Alignment targetAnchor;
  final Alignment followerAnchor;
  final Offset offset;
  final EdgeInsets safePadding;
  final double screenMargin;


  const MenuPositionDelegate ({
    required this.targetOffset,
    required this.targetSize,
    required this.targetAnchor,
    required this.followerAnchor,
    required this.offset,
    required this.safePadding,
    required this.screenMargin
  });


  @override BoxConstraints getConstraintsForChild (BoxConstraints constraints) {

    final double maxWidth = (constraints.maxWidth - safePadding.horizontal - screenMargin * 2).clamp(0, double.infinity);
    final double maxHeight = (constraints.maxHeight - safePadding.vertical - screenMargin * 2).clamp(0, double.infinity);


    return (

      BoxConstraints (
        maxWidth: maxWidth,
        maxHeight: maxHeight
      )

    );

  }


  @override Offset getPositionForChild (Size size, Size childSize) {

    final double minX = (safePadding.left + screenMargin);
    final double maxX = (size.width - safePadding.right - screenMargin - childSize.width).clamp(minX, double.infinity);

    final double minY = (safePadding.top + screenMargin);
    final double maxY = (size.height - safePadding.bottom - screenMargin - childSize.height).clamp(minY, double.infinity);


    // Расчет позиции:

    final Offset targetPoint = (targetOffset + targetAnchor.alongSize (targetSize));
    final Offset followerPoint = followerAnchor.alongSize (childSize);
    Offset position = (targetPoint - followerPoint + offset);


    // Автоматический переворот по вертикали, если меню не помещается снизу / сверху:

    final bool overflowsBottom = (position.dy > maxY);
    final bool overflowsTop = (position.dy < minY);


    if (overflowsBottom || overflowsTop) {

      final Alignment flippedTargetAnchor = Alignment (targetAnchor.x, -targetAnchor.y);
      final Alignment flippedFollowerAnchor = Alignment (followerAnchor.x, -followerAnchor.y);
      final Offset flippedOffset = Offset (offset.dx, -offset.dy);

      final Offset flippedTargetPoint = (targetOffset + flippedTargetAnchor.alongSize (targetSize));
      final Offset flippedFollowerPoint = flippedFollowerAnchor.alongSize (childSize);
      final Offset flippedPosition = (flippedTargetPoint - flippedFollowerPoint + flippedOffset);


      // Применение перевернутой позици только если она лучше вписывается в экран:

      final bool fitsAfterFlip = ((flippedPosition.dy >= minY) && (flippedPosition.dy <= maxY));

      if (fitsAfterFlip) {

        position = flippedPosition;

      }

    }


    // Финальное ограничение в пределах безопасных границ экрана:

    final double clampedX = position.dx.clamp (minX, maxX);
    final double clampedY = position.dy.clamp (minY, maxY);


    return (

      Offset (clampedX, clampedY)

    );

  }


  @override bool shouldRelayout (covariant MenuPositionDelegate oldDelegate) {

    return (

      (targetOffset != oldDelegate.targetOffset) ||
      (targetSize != oldDelegate.targetSize) ||
      (targetAnchor != oldDelegate.targetAnchor) ||
      (followerAnchor != oldDelegate.followerAnchor) ||
      (offset != oldDelegate.offset) ||
      (safePadding != oldDelegate.safePadding) ||
      (screenMargin != oldDelegate.screenMargin)

    );

  }

}



class MenuTransition extends StatelessWidget {

  final Animation <double> animation;
  final Alignment offsetStartPoint;
  final Widget child;


  const MenuTransition ({
    super.key,
    required this.animation,
    required this.offsetStartPoint,
    required this.child
  });


  @override Widget build (BuildContext context) {

    final CurvedAnimation fadeAnimation = CurvedAnimation (
      parent: animation,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn
    );


    if (animation.status == AnimationStatus.reverse) {

      return (

        FadeTransition (
          opacity: fadeAnimation,
          child: child
        )

      );

    }


    final Animation <double> scaleAnimation = Tween<double>(begin: 0.975, end: 1).animate(
      CurvedAnimation (
        parent: animation,
        curve: Curves.easeOut
      )
    );


    return (

      FadeTransition (
        opacity: fadeAnimation,
        child: ScaleTransition (
          alignment: offsetStartPoint,
          scale: scaleAnimation,
          child: child
        )
      )

    );

  }

}