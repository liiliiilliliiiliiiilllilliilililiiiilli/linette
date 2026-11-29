// Controller menu - Controllers

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/arsenal/arsenal.dart';
import 'package:linette/app/windows/arsenal/models/tab/tab.dart';
import 'widgets/controller/controller.dart';



class Controllers extends StatelessWidget {

  const Controllers ({
    super.key
  });


  @override Widget build (BuildContext context) {

    Future <void> switchToArsenalWindow (ArsenalWindowTab tab) async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      context.methods.navigateBack (context);


      await contextRoot.methods.openWindow (
        contextRoot,
        container,
        window: ArsenalWindow (
          tab: tab
        )
      );

    }


    return (

      Column (
        spacing: 8,
        children: [
          Controller (
            context.texts.menuControllerController_1,
            onPress: () => switchToArsenalWindow (ArsenalWindowTab.bypassing),
            switchValue: true
          ),
          Controller (
            context.texts.menuControllerController_2,
            onPress: () => switchToArsenalWindow (ArsenalWindowTab.platform),
            switchValue: true
          ),
          Controller (
            context.texts.menuControllerController_3,
            onPress: () => switchToArsenalWindow (ArsenalWindowTab.exchange),
            switchValue: false
          ),
          Controller (
            context.texts.menuControllerController_4,
            onPress: () => switchToArsenalWindow (ArsenalWindowTab.decentralization),
            switchValue: false
          ),
          Controller (
            context.texts.menuControllerController_5,
            onPress: () => switchToArsenalWindow (ArsenalWindowTab.spam),
            switchValue: false
          )
        ]
      )

    );

  }

}