// Action global widget

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/windows/hint/hint.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';



class ActionComponent extends ConsumerWidget {

  final String text;
  final void Function ()? onPress;


  const ActionComponent (
    this.text, {
    super.key,
    this.onPress
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    Future <void> onPress () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      context.methods.freeze (ref);


      this.onPress?.call ();


      await Future.delayed (const Duration (milliseconds: 150));


      if (!contextRoot.mounted) {

        return;

      }


      await contextRoot.methods.openWindow (
        contextRoot,
        container,
        window: const HintWindow ()
      );

    }


    return (

      Container (
        width: double.infinity,
        padding: const EdgeInsets.symmetric (
          horizontal: 12
        ),
        child: Column (
          spacing: 12,
          children: [
            TextButtonComponent (
              text,
              isExpanded: true,
              onPress: onPress,
              icons: TextButtonIcons (
                right: TextButtonIcon (
                  context.icons.buttonAppBarBack,
                  size: 13.5
                )
              )
            )
          ]
        )
      )

    );

  }

}