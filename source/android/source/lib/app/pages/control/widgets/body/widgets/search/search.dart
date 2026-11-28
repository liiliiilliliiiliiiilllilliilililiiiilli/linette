// Control page - Body - Search

import 'package:flutter/material.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/linertextfield/linertextfield.dart';



class Search extends StatelessWidget {

  const Search ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      LinerTextField (context.texts.pageControlBodySearch)

    );

  }

}