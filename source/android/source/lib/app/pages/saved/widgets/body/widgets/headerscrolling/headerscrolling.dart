// Saved page - Body - Header scrolling

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/windows/arsenal/arsenal.dart';
import 'package:linette/app/windows/arsenal/models/tab/tab.dart';
import 'package:linette/app/widgets/action/action.dart';
import 'package:linette/app/widgets/hint/hint.dart';
import 'package:linette/app/widgets/stats/stats.dart';
import 'package:linette/app/widgets/stats/widgets/stata/stata.dart';
import 'package:linette/app/widgets/stats/widgets/stata/models/quality/quality.dart';



class HeaderScrolling extends ConsumerWidget {

  const HeaderScrolling ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    const double maxContentWidth = 560;


    void onPressAction () async {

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
          tab: ArsenalWindowTab.bypass
        )
      );

    }


    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Hint (context.texts.pageSavedBodyHint),
          const SizedBox (
            height: 16
          ),
          Center (
            child: ConstrainedBox (
              constraints: const BoxConstraints (
                maxWidth: maxContentWidth
              ),
              child: Stats ([
                Stata (
                  name: context.texts.pageSavedBodyStats_1_Name,
                  value: context.texts.pageSavedBodyStats_1_Value,
                  valueQuality: StataQuality.good
                ),
                Stata (
                  name: context.texts.pageSavedBodyStats_2_Name,
                  value: context.texts.pageSavedBodyStats_2_Value,
                  valueQuality: StataQuality.medium
                ),
                Stata (
                  name: context.texts.pageSavedBodyStats_3_Name,
                  value: context.texts.pageSavedBodyStats_3_Value,
                  valueQuality: StataQuality.good
                )
              ])
            )
          ),
          const SizedBox (
            height: 16
          ),
          Center (
            child: ConstrainedBox (
              constraints: const BoxConstraints (
                maxWidth: maxContentWidth
              ),
              child: ActionComponent (
                context.texts.pageSavedBodyAction,
                onPress: onPressAction
              )
            )
          ),
          const SizedBox (
            height: 32
          )
        ]
      )

    );

  }

}