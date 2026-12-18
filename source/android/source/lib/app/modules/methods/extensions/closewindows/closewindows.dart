// Methods module - Close windows

import 'package:flutter/material.dart';
import 'package:linette/app/modules/methods/methods.dart';



extension CloseWindowsExtension on AppMethods {

  void closeWindows (BuildContext context) {

    Navigator.of(context, rootNavigator: true).popUntil((Route <dynamic> route) => route is PageRoute);

  }

}