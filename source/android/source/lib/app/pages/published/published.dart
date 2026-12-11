// Published page

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/hooks/usescrollfab/usescrollfab.dart';
import 'package:linette/app/widgets/pagewrapper/pagewrapper.dart';
import 'widgets/appbar/appbar.dart';
import 'widgets/body/body.dart';
import 'widgets/floatingactionbutton/floatingactionbutton.dart';



class PublishedPage extends HookWidget {

  static const String address = '/published';


  const PublishedPage ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ScrollController scrollController = useScrollController ();

    final ScrollFab scrollFab = useScrollFab (scrollController);


    return (

      PageWrapper (
        child: NotificationListener <ScrollNotification> (  // Для контроля floating action button
          onNotification: scrollFab.onNotification,
          child: Scaffold (
            appBar: const AppBarComponent (),
            body: BodyComponent (
              scrollController: scrollController
            ),
            floatingActionButton: FloatingActionButtonComponent (
              onPress: scrollFab.onPress,
              scrollFabMode: scrollFab.mode
            ),
            backgroundColor: context.colors.bodyBackPrime,
            resizeToAvoidBottomInset: false
          )
        )
      )

    );

  }

}