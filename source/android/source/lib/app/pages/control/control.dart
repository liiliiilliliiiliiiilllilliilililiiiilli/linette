// Control page

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/pagewrapper/pagewrapper.dart';
import 'widgets/appbar/appbar.dart';
import 'widgets/body/body.dart';
import 'widgets/floatingactionbutton/floatingactionbutton.dart';



class ControlPage extends StatelessWidget {

  static const String address = '/control';


  const ControlPage ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      PageWrapper (
        child: Scaffold (
          appBar: const AppBarComponent (),
          body: const BodyComponent (),
          floatingActionButton: const FloatingActionButtonComponent (),
          backgroundColor: context.colors.bodyBackPrime,
          resizeToAvoidBottomInset: false
        )
      )

    );

  }

}