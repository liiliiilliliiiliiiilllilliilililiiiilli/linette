// Liner text field global widget - Filter options - Filter option

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/menus/choose/choose.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import '../../../../widgets/scope/scope.dart';



class FilterOption extends HookConsumerWidget {

  final String title;
  final bool isActive;
  final ChooseMenu menu;


  const FilterOption (
    this.title, {
    super.key,
    required this.isActive,
    required this.menu
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> isPressed = useState (false);


    Future <void> onPress () async {

      final Scope? scope = Scope.maybeOf (context);


      scope?.onMenuOpen ();


      await context.methods.openMenu (
        context,
        ref,
        menu: menu,
        targetAnchor: Alignment.bottomCenter,
        followerAnchor: Alignment.topCenter,
        offsetStartPoint: Alignment.topCenter
      );


      scope?.onMenuClose ();

    }


    final Color colorBack;
    final Color colorBorder;
    final Color colorText;
    final Color colorIcon;


    switch (isActive) {

      case true:

        colorBack = context.colors.filterOptionBackChosen;
        colorBorder = context.colors.filterOptionBorderChosen;
        colorText = context.colors.filterOptionTextChosen;
        colorIcon = context.colors.filterOptionTextIconChosen;

        break;

      case false:

        colorBack = context.colors.filterOptionBackNotChosen;
        colorBorder = context.colors.filterOptionBorderNotChosen;
        colorText = context.colors.filterOptionTextNotChosen;
        colorIcon = context.colors.filterOptionTextIconNotChosen;

        break;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: Padding (
          padding: const EdgeInsets.all (3),
          child: PresserAnimator (
            isPressed: isPressed,
            child: Container (
              decoration: BoxDecoration (
                border: Border.all (
                  width: 2,
                  color: colorBorder
                ),
                borderRadius: BorderRadius.circular (8),
                color: colorBack
              ),
              padding: const EdgeInsets.symmetric (
                horizontal: 12,
                vertical: 9
              ),
              child: Row (
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  AnimatedDefaultTextStyle (
                    key: ValueKey ('filterOptionText-${context.colors}'),
                    duration: const Duration (
                      milliseconds: 128
                    ),
                    curve: Curves.easeOut,
                    style: TextStyle (
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      height: 1,
                      color: colorText
                    ),
                    child: Text (title)
                  ),
                  TweenAnimationBuilder <Color?> (
                    key: ValueKey ('filterOptionIcon-${context.colors}'),
                    duration: const Duration (
                      milliseconds: 128
                    ),
                    curve: Curves.easeOut,
                    tween: ColorTween (
                      end: colorIcon
                    ),
                    builder: (BuildContext context, Color? color, Widget? child) {
                      return (
                        ColorFiltered (
                          colorFilter: ColorFilter.mode (
                            color ?? context.colors.filterOptionTextIconChosen,
                            BlendMode.srcIn
                          ),
                          child: child
                        )
                      );
                    },
                    child: SvgPicture.asset (
                      context.icons.windowBodyActionChoice,
                      width: 8,
                      height: 8
                    )
                  )
                ]
              )
            )
          )
        )
      )

    );

  }

}