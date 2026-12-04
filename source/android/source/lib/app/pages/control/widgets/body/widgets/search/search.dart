// Control page - Body - Search

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/menus/choose/choose.dart';
import 'package:linette/app/menus/choose/widgets/choice/choice.dart';
import 'package:linette/app/widgets/linertextfield/linertextfield.dart';
import 'package:linette/app/widgets/linertextfield/widgets/filteroptions/filteroptions.dart';
import 'package:linette/app/widgets/linertextfield/widgets/filteroptions/widgets/filteroption/filteroption.dart';



class Search extends HookConsumerWidget {

  const Search ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <int> filterOption_1_SelectedChoiceMemory = useState (0);
    final ValueNotifier <int> filterOption_2_SelectedChoiceMemory = useState (0);
    final ValueNotifier <int> filterOption_3_SelectedChoiceMemory = useState (0);
    final ValueNotifier <int> filterOption_4_SelectedChoiceMemory = useState (0);

    final ValueNotifier <int> filterOption_1_SelectedChoice = useState (0);
    final ValueNotifier <int> filterOption_2_SelectedChoice = useState (0);
    final ValueNotifier <int> filterOption_3_SelectedChoice = useState (0);
    final ValueNotifier <int> filterOption_4_SelectedChoice = useState (0);

    final ValueNotifier <bool> isIconFirstVisible = useState (false);
    final ValueNotifier <bool> isIconFirstActive = useState (false);

    final ValueNotifier <bool> isFieldActive = useState (false);


    final void Function (bool) onActiveChanged = useCallback ((bool isActive) {

      isFieldActive.value = isActive;

    }, [isFieldActive]);


    bool hasActiveFilters () {

      return (

        (filterOption_1_SelectedChoice.value != 0) ||
        (filterOption_2_SelectedChoice.value != 0) ||
        (filterOption_3_SelectedChoice.value != 0) ||
        (filterOption_4_SelectedChoice.value != 0)

      );

    }


    bool hasMemory () {

      return (

        (filterOption_1_SelectedChoiceMemory.value != 0) ||
        (filterOption_2_SelectedChoiceMemory.value != 0) ||
        (filterOption_3_SelectedChoiceMemory.value != 0) ||
        (filterOption_4_SelectedChoiceMemory.value != 0)

      );

    }


    void clearMemory () {

      filterOption_1_SelectedChoiceMemory.value = 0;
      filterOption_2_SelectedChoiceMemory.value = 0;
      filterOption_3_SelectedChoiceMemory.value = 0;
      filterOption_4_SelectedChoiceMemory.value = 0;

    }


    void syncIcon () {

      final bool isActive = hasActiveFilters ();


      isIconFirstActive.value = isActive;

      isIconFirstVisible.value = isActive || hasMemory ();

    }


    Future <void> onPressChoice (ValueNotifier <int> filterOption, int index) async {

      await Future.delayed (const Duration (milliseconds: 80));


      if (!context.mounted) {

        return;

      }


      filterOption.value = index;


      if (index != 0) {

        clearMemory ();

      }


      syncIcon ();


      context.methods.navigateBack (context);

    }


    void iconFirstOnPress () {

      void save () {

        filterOption_1_SelectedChoiceMemory.value = filterOption_1_SelectedChoice.value;
        filterOption_2_SelectedChoiceMemory.value = filterOption_2_SelectedChoice.value;
        filterOption_3_SelectedChoiceMemory.value = filterOption_3_SelectedChoice.value;
        filterOption_4_SelectedChoiceMemory.value = filterOption_4_SelectedChoice.value;

        filterOption_1_SelectedChoice.value = 0;
        filterOption_2_SelectedChoice.value = 0;
        filterOption_3_SelectedChoice.value = 0;
        filterOption_4_SelectedChoice.value = 0;

      }


      void load () {

        filterOption_1_SelectedChoice.value = filterOption_1_SelectedChoiceMemory.value;
        filterOption_2_SelectedChoice.value = filterOption_2_SelectedChoiceMemory.value;
        filterOption_3_SelectedChoice.value = filterOption_3_SelectedChoiceMemory.value;
        filterOption_4_SelectedChoice.value = filterOption_4_SelectedChoiceMemory.value;

        clearMemory ();

      }


      if (hasActiveFilters ()) {

        save ();

      }

      else {

        load ();

      }


      syncIcon ();

    }


    void iconSecondOnPress () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, HomePage.address);

    }


    return (

      LinerTextField (
        context.texts.pageControlBodySearch,
        isIconFirstVisible: isIconFirstVisible.value && isFieldActive.value,
        isIconFirstActive: isIconFirstActive.value,
        onActiveChanged: onActiveChanged,
        iconFirstOnPress: iconFirstOnPress,
        iconSecondOnPress: iconSecondOnPress,
        filterOptions: FilterOptions ([
          FilterOption (
            context.texts.pageControlBodySearchFilterOptions_1,
            isActive: filterOption_1_SelectedChoice.value != 0,
            menu: ChooseMenu ([
              Choice (
                context.texts.pageControlBodySearchFilterOptionsVariantDefault,
                onPress: () => onPressChoice (filterOption_1_SelectedChoice, 0),
                isChosen: filterOption_1_SelectedChoice.value == 0
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_1_Variant_1,
                onPress: () => onPressChoice (filterOption_1_SelectedChoice, 1),
                isChosen: filterOption_1_SelectedChoice.value == 1
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_1_Variant_2,
                onPress: () => onPressChoice (filterOption_1_SelectedChoice, 2),
                isChosen: filterOption_1_SelectedChoice.value == 2
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_1_Variant_3,
                onPress: () => onPressChoice (filterOption_1_SelectedChoice, 3),
                isChosen: filterOption_1_SelectedChoice.value == 3
              )
            ])
          ),
          FilterOption (
            context.texts.pageControlBodySearchFilterOptions_2,
            isActive: filterOption_2_SelectedChoice.value != 0,
            menu: ChooseMenu ([
              Choice (
                context.texts.pageControlBodySearchFilterOptionsVariantDefault,
                onPress: () => onPressChoice (filterOption_2_SelectedChoice, 0),
                isChosen: filterOption_2_SelectedChoice.value == 0
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_2_Variant_1,
                onPress: () => onPressChoice (filterOption_2_SelectedChoice, 1),
                isChosen: filterOption_2_SelectedChoice.value == 1
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_2_Variant_2,
                onPress: () => onPressChoice (filterOption_2_SelectedChoice, 2),
                isChosen: filterOption_2_SelectedChoice.value == 2
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_2_Variant_3,
                onPress: () => onPressChoice (filterOption_2_SelectedChoice, 3),
                isChosen: filterOption_2_SelectedChoice.value == 3
              )
            ])
          ),
          FilterOption (
            context.texts.pageControlBodySearchFilterOptions_3,
            isActive: filterOption_3_SelectedChoice.value != 0,
            menu: ChooseMenu ([
              Choice (
                context.texts.pageControlBodySearchFilterOptionsVariantDefault,
                onPress: () => onPressChoice (filterOption_3_SelectedChoice, 0),
                isChosen: filterOption_3_SelectedChoice.value == 0
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_3_Variant_1,
                onPress: () => onPressChoice (filterOption_3_SelectedChoice, 1),
                isChosen: filterOption_3_SelectedChoice.value == 1
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_3_Variant_2,
                onPress: () => onPressChoice (filterOption_3_SelectedChoice, 2),
                isChosen: filterOption_3_SelectedChoice.value == 2
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_3_Variant_3,
                onPress: () => onPressChoice (filterOption_3_SelectedChoice, 3),
                isChosen: filterOption_3_SelectedChoice.value == 3
              )
            ])
          ),
          FilterOption (
            context.texts.pageControlBodySearchFilterOptions_4,
            isActive: filterOption_4_SelectedChoice.value != 0,
            menu: ChooseMenu ([
              Choice (
                context.texts.pageControlBodySearchFilterOptionsVariantDefault,
                onPress: () => onPressChoice (filterOption_4_SelectedChoice, 0),
                isChosen: filterOption_4_SelectedChoice.value == 0
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_4_Variant_1,
                onPress: () => onPressChoice (filterOption_4_SelectedChoice, 1),
                isChosen: filterOption_4_SelectedChoice.value == 1
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_4_Variant_2,
                onPress: () => onPressChoice (filterOption_4_SelectedChoice, 2),
                isChosen: filterOption_4_SelectedChoice.value == 2
              ),
              Choice (
                context.texts.pageControlBodySearchFilterOptions_4_Variant_3,
                onPress: () => onPressChoice (filterOption_4_SelectedChoice, 3),
                isChosen: filterOption_4_SelectedChoice.value == 3
              )
            ])
          )
        ])
      )

    );

  }

}