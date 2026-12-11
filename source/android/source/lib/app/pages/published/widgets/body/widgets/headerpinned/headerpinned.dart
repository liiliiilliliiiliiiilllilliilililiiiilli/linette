// Published page - Body - Header pinned

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/liner/liner.dart';
import 'package:linette/app/widgets/listactions/listactions.dart';



class HeaderPinned extends HookWidget {

  const HeaderPinned ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <int> numServers = useState (8);


    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Liner (
            context.texts.pagePublishedBodyLiner (numServers.value),
            colorBack: context.colors.bodyBack
          ),
          const SizedBox (
            height: 8 * 2
          ),
          const ListActions ()
        ]
      )

    );

  }

}