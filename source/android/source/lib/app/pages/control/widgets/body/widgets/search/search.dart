// Control page - Body - Search

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/filteroptions/filteroptions.dart';
import 'package:linette/app/pages/results/results.dart';
import 'package:linette/app/widgets/linertextfield/linertextfield.dart';



class Search extends HookConsumerWidget {

  final double? maxWidth;


  const Search ({
    super.key,
    this.maxWidth
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    void iconSecondOnPress () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, ResultsPage.address);

    }


    final UseFilterOptionsResult filters = useFilterOptions ([
      FilterOptionSpec (
        title: context.texts.pageControlBodySearchFilterOptions_1,
        choices: [
          context.texts.pageControlBodySearchFilterOptionsVariantDefault,
          context.texts.pageControlBodySearchFilterOptions_1_Variant_1,
          context.texts.pageControlBodySearchFilterOptions_1_Variant_2,
          context.texts.pageControlBodySearchFilterOptions_1_Variant_3
        ]
      ),
      FilterOptionSpec (
        title: context.texts.pageControlBodySearchFilterOptions_2,
        choices: [
          context.texts.pageControlBodySearchFilterOptionsVariantDefault,
          context.texts.pageControlBodySearchFilterOptions_2_Variant_1,
          context.texts.pageControlBodySearchFilterOptions_2_Variant_2,
          context.texts.pageControlBodySearchFilterOptions_2_Variant_3
        ]
      ),
      FilterOptionSpec (
        title: context.texts.pageControlBodySearchFilterOptions_3,
        choices: [
          context.texts.pageControlBodySearchFilterOptionsVariantDefault,
          context.texts.pageControlBodySearchFilterOptions_3_Variant_1,
          context.texts.pageControlBodySearchFilterOptions_3_Variant_2,
          context.texts.pageControlBodySearchFilterOptions_3_Variant_3
        ]
      ),
      FilterOptionSpec (
        title: context.texts.pageControlBodySearchFilterOptions_4,
        choices: [
          context.texts.pageControlBodySearchFilterOptionsVariantDefault,
          context.texts.pageControlBodySearchFilterOptions_4_Variant_1,
          context.texts.pageControlBodySearchFilterOptions_4_Variant_2,
          context.texts.pageControlBodySearchFilterOptions_4_Variant_3
        ]
      )
    ]);


    return (

      LinerTextField (
        context.texts.pageControlBodySearchHint,
        isIconFirstVisible: filters.isIconFirstVisible,
        isIconFirstActive: filters.isIconFirstActive,
        onActiveChanged: filters.onActiveChanged,
        iconFirstOnPress: filters.iconFirstOnPress,
        iconSecondOnPress: iconSecondOnPress,
        maxWidth: maxWidth,
        filterOptions: filters.filterOptions
      )

    );

  }

}