// Results page

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/hooks/usescrollfab/usescrollfab.dart';
import 'package:linette/app/widgets/pagewrapper/pagewrapper.dart';
import 'widgets/appbar/appbar.dart';
import 'widgets/body/body.dart';
import 'widgets/floatingactionbutton/floatingactionbutton.dart';



class ResultsPage extends HookWidget {

  static const String address = '/results';


  const ResultsPage ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ScrollController scrollController = useScrollController ();

    final UseScrollFabResult fab = useScrollFab (scrollController);


    return (

      PageWrapper (
        child: NotificationListener <ScrollNotification> (  // Для floating action button
          onNotification: fab.onNotification,
          child: Scaffold (
            appBar: const AppBarComponent (),
            body: BodyComponent (
              scrollController: scrollController
            ),
            floatingActionButton: FloatingActionButtonComponent (
              mode: fab.mode,
              onPress: fab.onPress
            ),
            backgroundColor: context.colors.bodyBackPrime,
            resizeToAvoidBottomInset: false
          )
        )
      )

    );

  }

}