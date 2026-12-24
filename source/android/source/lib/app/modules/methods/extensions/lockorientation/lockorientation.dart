// Methods module - Lock orientation

import 'package:flutter/services.dart';
import 'package:linette/app/modules/methods/methods.dart';



extension LockOrientationExtension on AppMethods {

  Future <void> lockOrientation () async {

    await SystemChrome.setPreferredOrientations ([
      DeviceOrientation.portraitUp
    ]);

  }

}