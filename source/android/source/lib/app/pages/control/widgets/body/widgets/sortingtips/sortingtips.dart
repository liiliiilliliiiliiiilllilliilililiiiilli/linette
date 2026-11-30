// Control page - Body - Sorting tips

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'widgets/tips/tips.dart';
import 'widgets/action/action.dart';



class SortingTips extends HookWidget {

  const SortingTips ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> state = useState (false);


    return (

      (state.value) ? (
        const Tips ()
      ) : (
        const ActionTipComponent ()
      )

    );

  }

}