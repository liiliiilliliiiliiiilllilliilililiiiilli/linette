// Published page - Body - Header pinned

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/liner/liner.dart';
import 'package:linette/app/widgets/listactions/listactions.dart';
import 'package:linette/app/widgets/listactions/models/type/type.dart';



class HeaderPinned extends StatelessWidget {

  const HeaderPinned ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Liner (
            context.texts.pagePublishedBodyLiner (3),
            colorBack: context.colors.bodyBack
          ),
          const SizedBox (
            height: 8 * 2
          ),
          const ListActions (
            type: ListActionsType.published
          )
        ]
      )

    );

  }

}