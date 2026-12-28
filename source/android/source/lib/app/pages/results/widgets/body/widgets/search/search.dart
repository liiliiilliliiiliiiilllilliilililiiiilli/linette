// Results page - Body - Search

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/filteroptions/filteroptions.dart';
import 'package:linette/app/widgets/linertextfield/linertextfield.dart';



class SearchComponent extends HookWidget {

  const SearchComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    const double maxContentWidth = 560;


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

      return;

    }


    return (

      LinerTextField (
        context.texts.pageResultsBodySearchHint,
        isIconFirstVisible: filters.isIconFirstVisible,
        isIconFirstActive: filters.isIconFirstActive,
        onActiveChanged: filters.onActiveChanged,
        iconFirstOnPress: filters.iconFirstOnPress,
        iconSecondOnPress: iconSecondOnPress,
        maxWidth: maxContentWidth,
        filterOptions: filters.filterOptions
      )

    );

  }

}