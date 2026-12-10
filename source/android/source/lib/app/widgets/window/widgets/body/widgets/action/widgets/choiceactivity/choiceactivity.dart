// Window global widget - Body - Action - Choice activity

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/menus/choose/choose.dart';
import 'package:linette/app/widgets/presser/presser.dart';



class ChoiceActivity extends HookConsumerWidget {

  final String text;
  final ChooseMenu menu;
  final VoidCallback? onOpen;
  final VoidCallback? onClose;


  const ChoiceActivity (
    this.text, {
    super.key,
    required this.menu,
    this.onOpen,
    this.onClose
  });


  Future <void> open (BuildContext context, WidgetRef ref) async {

    onOpen?.call ();


    await context.methods.openMenu (
      context,
      ref,
      menu: menu,
      offsetStartPoint: Alignment.topRight
    );


    onClose?.call ();

  }


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> isPressed = useState (false);


    return (

      Presser (
        onPress: () => open (context, ref),
        isPressed: isPressed,
        child: Padding (
          padding: const EdgeInsets.all (3),
          child: Row (
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              AnimatedSize (
                duration: const Duration (
                  milliseconds: 150
                ),
                curve: Curves.easeInOutCubic,
                alignment: Alignment.centerRight,
                clipBehavior: Clip.none,
                child: AnimatedSwitcher (
                  duration: const Duration (
                    milliseconds: 150
                  ),
                  switchInCurve: Curves.easeInOutCubic,
                  switchOutCurve: Curves.easeInOutCubic,
                  transitionBuilder: (Widget child, Animation <double> animation) {
                    return (
                      FadeTransition (
                        opacity: animation,
                        child: child
                      )
                    );
                  },
                  layoutBuilder: (Widget? currentChild, List <Widget> previousChildren) {
                    return (
                      Stack (
                        alignment: Alignment.centerRight,
                        clipBehavior: Clip.none,
                        children: [
                          for (final Widget child in previousChildren) (  // Уходящая надпись не задает ширину
                            Positioned (
                              right: 0,
                              top: 0,
                              bottom: 0,
                              child: IgnorePointer (
                                child: ExcludeSemantics (
                                  child: child
                                )
                              )
                            )
                          ),
                          if (currentChild != null) (
                            currentChild
                          )
                        ]
                      )
                    );
                  },
                  child: KeyedSubtree (
                    key: ValueKey <String> (text),
                    child: Text (
                      text,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle (
                        fontWeight: FontWeight.w500,
                        fontSize: 15.5,
                        height: 1,
                        color: context.colors.windowBodyActionRegular
                      )
                    )
                  )
                )
              ),
              SvgPicture.asset (
                context.icons.windowBodyActionChoice,
                width: 8,
                height: 8,
                colorFilter: ColorFilter.mode (
                  context.colors.windowBodyActionRegular,
                  BlendMode.srcIn
                )
              )
            ]
          )
        )
      )

    );

  }

}