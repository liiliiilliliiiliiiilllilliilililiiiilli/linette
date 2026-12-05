// Results page - Body - Liner

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/liner/liner.dart';



class LinerComponent extends HookConsumerWidget {

  const LinerComponent ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {


    return (

      Liner (
        context.texts.pageResultsBodyLiner,
        colorBack: context.colors.bodyBack
      )

    );

  }

}