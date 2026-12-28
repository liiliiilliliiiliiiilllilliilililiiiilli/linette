// Published page - Body - Header scrolling

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/windows/wallet/wallet.dart';
import 'package:linette/app/widgets/action/action.dart';
import 'package:linette/app/widgets/connectionsgraphblock/connectionsgraphblock.dart';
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
        window: const WalletWindow ()
      );

    }


    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center (
            child: ConstrainedBox (
              constraints: const BoxConstraints (
                maxWidth: maxContentWidth
              ),
              child: ConnectionsGraphBlock (
                title: context.texts.pagePublishedBodyConnectionsGraphBlockTitle,
                graph: const [4.2, 3.8, 4, 3.3, 3.5, 2.8, 3, 2.3, 2.5, 1.9]
              )
            )
          ),
          const SizedBox (
            height: 32
          ),
          Hint (context.texts.pagePublishedBodyHint),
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
                  name: context.texts.pagePublishedBodyStats_1_Name,
                  value: context.texts.pagePublishedBodyStats_1_Value,
                  valueQuality: StataQuality.medium
                ),
                Stata (
                  name: context.texts.pagePublishedBodyStats_2_Name,
                  value: context.texts.pagePublishedBodyStats_2_Value,
                  valueQuality: StataQuality.good
                ),
                Stata (
                  name: context.texts.pagePublishedBodyStats_3_Name,
                  value: context.texts.pagePublishedBodyStats_3_Value,
                  valueQuality: StataQuality.good
                ),
                Stata (
                  name: context.texts.pagePublishedBodyStats_5_Name,
                  value: context.texts.pagePublishedBodyStats_5_Value,
                  valueQuality: StataQuality.good
                ),
                Stata (
                  name: context.texts.pagePublishedBodyStats_4_Name,
                  value: context.texts.pagePublishedBodyStats_4_Value,
                  valueQuality: StataQuality.neutral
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
                context.texts.pagePublishedBodyAction,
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