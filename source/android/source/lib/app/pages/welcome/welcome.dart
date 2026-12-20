// Welcome page

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/pagewrapper/pagewrapper.dart';
import 'widgets/appbar/appbar.dart';
import 'widgets/body/body.dart';



class WelcomePage extends HookWidget {

  static const String address = '/welcome';


  const WelcomePage ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ObjectRef <int> lastExitBackMs = useRef (0);


    void onPopInvokedWithResult (bool didPop, Object? result) {  // Для контроля 2 нажатий "назад"

      if (didPop) {

        return;

      }


      final int now = DateTime.now().millisecondsSinceEpoch;

      final bool pressedAgain = ((lastExitBackMs.value != 0) && ((now - lastExitBackMs.value) <= 2000));


      if (pressedAgain) {

        lastExitBackMs.value = 0;

        SystemNavigator.pop ();


        return;

      }


      lastExitBackMs.value = now;

    }


    return (

      PopScope (
        canPop: false,
        onPopInvokedWithResult: onPopInvokedWithResult,
        child: PageWrapper (
          child: Scaffold (
            appBar: const AppBarComponent (),
            body: const BodyComponent (),
            backgroundColor: context.colors.bodyBackPrime,
            resizeToAvoidBottomInset: false
          )
        )
      )

    );

  }

}