// Methods module - Navigate back until

import 'package:flutter/material.dart';
import 'package:linette/app/modules/methods/methods.dart';



extension NavigateBackUntilExtension on AppMethods {

  void navigateBackUntil (BuildContext context, String destination) {

    Navigator.of(context).popUntil((route) {

      return ((route.settings.name == destination) || (route.isFirst));

    });

  }

}