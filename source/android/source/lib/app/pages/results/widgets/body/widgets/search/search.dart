// Results page - Body - Search

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/hooks/usefilteroptions/usefilteroptions.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/linertextfield/linertextfield.dart';



class SearchComponent extends HookConsumerWidget {

  const SearchComponent ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final UseFilterOptionsResult filters = useFilterOptions ([
      FilterOptionSpec (
        title: context.texts.pageResultsBodySearchFilterOptions_1,
        choices: [
          context.texts.pageResultsBodySearchFilterOptionsVariantDefault,
          context.texts.pageResultsBodySearchFilterOptions_1_Variant_1,
          context.texts.pageResultsBodySearchFilterOptions_1_Variant_2,
          context.texts.pageResultsBodySearchFilterOptions_1_Variant_3
        ]
      ),
      FilterOptionSpec (
        title: context.texts.pageResultsBodySearchFilterOptions_2,
        choices: [
          context.texts.pageResultsBodySearchFilterOptionsVariantDefault,
          context.texts.pageResultsBodySearchFilterOptions_2_Variant_1,
          context.texts.pageResultsBodySearchFilterOptions_2_Variant_2,
          context.texts.pageResultsBodySearchFilterOptions_2_Variant_3
        ]
      ),
      FilterOptionSpec (
        title: context.texts.pageResultsBodySearchFilterOptions_3,
        choices: [
          context.texts.pageResultsBodySearchFilterOptionsVariantDefault,
          context.texts.pageResultsBodySearchFilterOptions_3_Variant_1,
          context.texts.pageResultsBodySearchFilterOptions_3_Variant_2,
          context.texts.pageResultsBodySearchFilterOptions_3_Variant_3
        ]
      ),
      FilterOptionSpec (
        title: context.texts.pageResultsBodySearchFilterOptions_4,
        choices: [
          context.texts.pageResultsBodySearchFilterOptionsVariantDefault,
          context.texts.pageResultsBodySearchFilterOptions_4_Variant_1,
          context.texts.pageResultsBodySearchFilterOptions_4_Variant_2,
          context.texts.pageResultsBodySearchFilterOptions_4_Variant_3
        ]
      )
    ]);


    void iconSecondOnPress () {

      // context.methods.freeze (ref);

      // context.methods.navigateTo (context, ResultsPage.address);

    }


    return (

      LinerTextField (
        context.texts.pageResultsBodySearchHint,
        isIconFirstVisible: filters.isIconFirstVisible,
        isIconFirstActive: filters.isIconFirstActive,
        onActiveChanged: filters.onActiveChanged,
        iconFirstOnPress: filters.iconFirstOnPress,
        iconSecondOnPress: iconSecondOnPress,
        filterOptions: filters.filterOptions
      )

    );

  }

}