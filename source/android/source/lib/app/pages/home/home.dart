// Home page

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/telephonyinfo/telephonyinfo.dart';
import 'package:linette/app/providers/wifiinfo/wifiinfo.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/pagewrapper/pagewrapper.dart';
import 'widgets/appbar/appbar.dart';
import 'widgets/body/body.dart';
import 'widgets/drawer/drawer.dart';



class HomePage extends HookConsumerWidget {

  static const String address = '/home';


  const HomePage ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);

    final ConnectionNotifier connectionNotifier = ref.read (connectionProvider.notifier);


    final GlobalKey <ScaffoldState> scaffoldKey = useMemoized (() => GlobalKey <ScaffoldState> ());

    final ValueNotifier <bool> drawerIsOpen = useState (false);

    final ObjectRef <int> lastExitBackMs = useRef (0);


    void onDrawerChanged (bool isOpened) {

      drawerIsOpen.value = isOpened;

      lastExitBackMs.value = 0;


      context.methods.freeze (ref);

    }


    void onPopInvokedWithResult (bool didPop, Object? result) {  // Для контроля 2 нажатий "назад"

      if (didPop) {

        return;

      }


      if (drawerIsOpen.value) {

        lastExitBackMs.value = 0;

        scaffoldKey.currentState?.closeDrawer ();


        return;

      }


      if ((status == ConnectionStatus.connecting) || (status == ConnectionStatus.autoConnecting)) {

        lastExitBackMs.value = 0;

        connectionNotifier.disconnect ();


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


    useEffect (() {  // Прогревание некоторых состояний

      ref.read (telephonyInfoProvider.future);

      ref.read (wifiInfoProvider.future);


      return null;

    }, const []);


    return (

      PopScope (
        canPop: false,
        onPopInvokedWithResult: onPopInvokedWithResult,
        child: PageWrapper (
          child: Scaffold (
            key: scaffoldKey,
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