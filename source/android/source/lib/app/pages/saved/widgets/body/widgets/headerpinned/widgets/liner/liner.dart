// Saved page - Body - Header pinned - Liner

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/liner/liner.dart';



class LinerComponent extends HookWidget {

  const LinerComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <int> numServers = useState (42);


    return (

      Liner (
        context.texts.pageSavedBodyLiner (numServers.value),
        colorBack: context.colors.bodyBack
      )

    );

  }

}