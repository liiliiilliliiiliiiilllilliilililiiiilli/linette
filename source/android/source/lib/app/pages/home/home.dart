// Home page

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/pagewrapper/pagewrapper.dart';
import 'widgets/appbar/appbar.dart';
import 'widgets/body/body.dart';
import 'widgets/drawer/drawer.dart';



class HomePage extends ConsumerWidget {

  static const String address = '/home';


  const HomePage ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);

    final ConnectionNotifier connectionNotifier = ref.read (connectionProvider.notifier);


    void onDrawerChanged (bool isOpened) {

      context.methods.freeze (ref);

    }


    void onPopInvokedWithResult (bool didPop, dynamic result) {

      if (didPop) {

        return;

      }


      if (status == ConnectionStatus.connecting) {

        connectionNotifier.toggle ();

      }

      else {

        SystemNavigator.pop ();

      }

    }


    return (

      PopScope (
        canPop: false,
        onPopInvokedWithResult: onPopInvokedWithResult,
        child: PageWrapper (
          child: Scaffold (
            appBar: const AppBarComponent (),
            body: const BodyComponent (),
            drawer: const DrawerComponent (),
            onDrawerChanged: onDrawerChanged,
            drawerEnableOpenDragGesture: false,
            backgroundColor: context.colors.bodyBackPrime,
            resizeToAvoidBottomInset: false
          )
        )
      )

    );

  }

}