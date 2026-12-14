// Control page - Body - Sorting tips - Action

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/windows/arsenal/arsenal.dart';
import 'package:linette/app/windows/arsenal/models/tab/tab.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';



class ActionComponent extends ConsumerWidget {

  const ActionComponent ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    void onPress () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      context.methods.freeze (ref);


      contextRoot.methods.navigateBackUntil (contextRoot, HomePage.address);


      await Future.delayed (const Duration (milliseconds: 300));


      if (!contextRoot.mounted) {

        return;

      }


      await contextRoot.methods.openWindow (
        contextRoot,
        container,
        window: const ArsenalWindow (
          tab: ArsenalWindowTab.platform
        )
      );

    }


    return (

      Padding (
        padding: const EdgeInsets.only (
          bottom: 16 * 2
        ),
        child: Transform.translate (
          offset: const Offset ((15.5 + 8) / 2, 0),
          child: TextButtonComponent (
            context.texts.pageControlBodySortingTipsAction,
            onPress: onPress,
            icons: TextButtonIcons (
              right: TextButtonIcon (
                context.icons.buttonTurnOnPlatform,
                size: 15.5
              )
            )
          )
        )
      )

    );

  }

}