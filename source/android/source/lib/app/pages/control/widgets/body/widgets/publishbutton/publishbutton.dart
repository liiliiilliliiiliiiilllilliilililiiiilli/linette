// Control page - Body - Publish button

import 'package:flutter/material.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/button/button.dart';



class PublishButton extends StatelessWidget {

  const PublishButton ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      ButtonComponent (
        onPress: () {},
        text: context.texts.pageControlBodyPublishButton,
      )

    );

  }

}