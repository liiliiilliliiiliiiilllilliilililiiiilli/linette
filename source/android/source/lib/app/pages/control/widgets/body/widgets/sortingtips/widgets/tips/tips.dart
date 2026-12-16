// Control page - Body - Sorting tips - Tips

import 'package:flutter/material.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'widgets/tip/tip.dart';



class Tips extends StatelessWidget {

  const Tips ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Column (
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8 * 3,
        children: [
          Tip (
            context.texts.pageControlBodySortingTipsTips_1,
            icon: context.icons.tipControlQuality
          ),
          Tip (
            context.texts.pageControlBodySortingTipsTips_2,
            icon: context.icons.tipControlPrise
          ),
          Tip (
            context.texts.pageControlBodySortingTipsTips_3,
            icon: context.icons.tipControlBalance
          )
        ]
      )

    );

  }

}