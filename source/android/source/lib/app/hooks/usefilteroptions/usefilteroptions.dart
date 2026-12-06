// Use filter options hook

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/menus/choose/choose.dart';
import 'package:linette/app/menus/choose/widgets/choice/choice.dart';
import 'package:linette/app/widgets/linertextfield/widgets/filteroptions/filteroptions.dart';
import 'package:linette/app/widgets/linertextfield/widgets/filteroptions/widgets/filteroption/filteroption.dart';



class FilterOptionSpec {  // Описание одного фильтра: заголовок и подписи вариантов (0-й - "по умолчанию")

  final String title;
  final List <String> choices;


  const FilterOptionSpec ({
    required this.title,
    required this.choices
  });

}



class FilterOptionsController extends ChangeNotifier {  // Контроллер состояния фильтров

  final List <int> _choices;
  final List <int> _choicesMemory;


  FilterOptionsController (int optionCount) : _choices = List<int>.filled(optionCount, 0), _choicesMemory = List<int>.filled(optionCount, 0);


  int get optionCount => _choices.length;


  int choice (int index) => _choices [index];

  bool isActive (int index) => _choices [index] != 0;


  bool get hasActiveFilters => _choices.any ((c) => (c != 0));

  bool get hasMemory => _choicesMemory.any ((c) => (c != 0));


  bool get isIconFirstActive => hasActiveFilters;

  bool get isIconFirstVisible => hasActiveFilters || hasMemory;


  void selectChoice (int optionIndex, int choiceIndex) {

    _choices [optionIndex] = choiceIndex;


    // Ручной выбор варианта = новая конфигурация, сохраненная больше не актуальна:

    if (choiceIndex != 0) {

      for (int i = 0; i < _choicesMemory.length; i ++) {

        _choicesMemory [i] = 0;

      }

    }


    notifyListeners ();

  }


  void toggleIconFirst () {

    if (hasActiveFilters) {

      for (int i = 0; i < _choices.length; i ++) {

        _choicesMemory [i] = _choices [i];

        _choices [i] = 0;

      }

    }

    else {

      for (int i = 0; i < _choices.length; i ++) {

        _choices [i] = _choicesMemory [i];

        _choicesMemory [i] = 0;

      }

    }


    notifyListeners ();

  }

}



class UseFilterOptionsResult {  // Результат хука

  final FilterOptionsController controller;
  final FilterOptions filterOptions;
  final bool isIconFirstVisible;
  final bool isIconFirstActive;
  final void Function (bool) onActiveChanged;
  final void Function () iconFirstOnPress;


  const UseFilterOptionsResult ({
    required this.controller,
    required this.filterOptions,
    required this.isIconFirstVisible,
    required this.isIconFirstActive,
    required this.onActiveChanged,
    required this.iconFirstOnPress
  });

}



UseFilterOptionsResult useFilterOptions (List <FilterOptionSpec> specs) {

  final BuildContext context = useContext ();


  final FilterOptionsController controller = useMemoized (() {

    return FilterOptionsController (specs.length);

  }, [specs.length]);


  useEffect (() {

    return () => controller.dispose ();

  }, [controller]);


  useListenable (controller);


  final ValueNotifier <bool> isFieldActive = useState (false);


  void onActiveChanged (bool isActive) {

    isFieldActive.value = isActive;

  }


  Future <void> handleChoice (int optionIndex, int choiceIndex) async {

    await Future.delayed (const Duration (milliseconds: 80));


    if (!context.mounted) {

      return;

    }


    controller.selectChoice (optionIndex, choiceIndex);

    context.methods.navigateBack (context);

  }


  final FilterOptions filterOptions = FilterOptions ([

    for (int i = 0; i < specs.length; i ++) (

      FilterOption (
        specs [i].title,
        isActive: controller.isActive (i),
        menu: ChooseMenu ([
          for (int j = 0; j < specs[i].choices.length; j ++)
            Choice (
              specs[i].choices[j],
              onPress: () => handleChoice (i, j),
              isChosen: controller.choice (i) == j
            )
        ])
      )

    )

  ]);


  return (

    UseFilterOptionsResult (
      controller: controller,
      filterOptions: filterOptions,
      isIconFirstVisible: controller.isIconFirstVisible && isFieldActive.value,
      isIconFirstActive: controller.isIconFirstActive,
      onActiveChanged: onActiveChanged,
      iconFirstOnPress: controller.toggleIconFirst
    )

  );

}