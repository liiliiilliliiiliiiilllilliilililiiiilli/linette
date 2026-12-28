// Decentralization page - Body

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/windows/arsenal/arsenal.dart';
import 'package:linette/app/windows/arsenal/models/tab/tab.dart';
import 'package:linette/app/widgets/action/action.dart';
import 'package:linette/app/widgets/arsenalgraphblock/arsenalgraphblock.dart';
import 'package:linette/app/widgets/arsenalgraphblock/models/type/type.dart';
import 'package:linette/app/widgets/hint/hint.dart';
import 'package:linette/app/widgets/stats/stats.dart';
import 'package:linette/app/widgets/stats/widgets/stata/stata.dart';
import 'package:linette/app/widgets/stats/widgets/stata/models/quality/quality.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';



class BodyComponent extends ConsumerWidget {

  const BodyComponent ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    const double maxContentWidth = 560;


    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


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
          tab: ArsenalWindowTab.decentralization
        )
      );

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: Container (
          padding: const EdgeInsets.only (
            top: 20,
            bottom: 40 + 16
          ),
          color: context.colors.bodyBack,
          child: LayoutBuilder (
            builder: (BuildContext context, BoxConstraints constraints) {
              return (
                SingleChildScrollView (
                  child: ConstrainedBox (
                    constraints: BoxConstraints (
                      minHeight: constraints.maxHeight
                    ),
                    child: Column (
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center (
                          child: ConstrainedBox (
                            constraints: const BoxConstraints (
                              maxWidth: maxContentWidth
                            ),
                            child: ArsenalGraphBlock (
                              type: ArsenalGraphBlockType.decentralization,
                              title: context.texts.pageDecentralizationBodyArsenalGraphBlockTitle,
                              graph: const [2.7, 2.9, 2.6, 2.8, 3, 2.7, 2.9, 2.8, 2.6, 2.9]
                            )
                          )
                        ),
                        const SizedBox (
                          height: 32
                        ),
                        Hint (context.texts.pageDecentralizationBodyHint),
                        const SizedBox (
                          height: 16
                        ),
                        Center (
                          child: ConstrainedBox (
                            constraints: const BoxConstraints (
                              maxWidth: maxContentWidth
                            ),
                            child: ActionComponent (
                              context.texts.pageDecentralizationBodyAction,
                              onPress: onPressAction
                            )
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
                            child: Stats ([
                              Stata (
                                name: context.texts.pageDecentralizationBodyArsenalGraphBlockStata_1_Name,
                                value: context.texts.pageDecentralizationBodyArsenalGraphBlockStata_1_Value,
                                valueQuality: StataQuality.neutral
                              ),
                              Stata (
                                name: context.texts.pageDecentralizationBodyArsenalGraphBlockStata_2_Name,
                                value: context.texts.pageDecentralizationBodyArsenalGraphBlockStata_2_Value,
                                valueQuality: StataQuality.good
                              )
                            ])
                          )
                        )
                      ]
                    )
                  )
                )
              );
            }
          )
        )
      )

    );

  }

}