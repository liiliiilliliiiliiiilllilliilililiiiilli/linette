// Results page - Body - Liner

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/liner/liner.dart';



class LinerComponent extends StatelessWidget {

  const LinerComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    const double maxContentWidth = 560;


    return (

      Liner (
        context.texts.pageResultsBodyLiner (5),
        colorBack: context.colors.bodyBack,
        maxWidth: maxContentWidth
      )

    );

  }

}