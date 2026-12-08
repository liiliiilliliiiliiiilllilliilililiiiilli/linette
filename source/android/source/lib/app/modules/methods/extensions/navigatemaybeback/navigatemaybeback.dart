// Methods module - Navigate maybe back

import 'package:flutter/material.dart';
import 'package:linette/app/modules/methods/methods.dart';



extension NavigateMaybeBackExtension on AppMethods {

  void navigateMaybeBack (BuildContext context) {

    Navigator.of(context).maybePop();

  }

}