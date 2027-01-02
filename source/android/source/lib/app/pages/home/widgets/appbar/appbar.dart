// Home page - App bar

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/easteregg/easteregg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/pages/control/control.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/leftbutton/leftbutton.dart';
import 'widgets/rightbutton/rightbutton.dart';
import 'widgets/title/title.dart';



class AppBarComponent extends HookConsumerWidget implements PreferredSizeWidget {

  const AppBarComponent ({
    super.key
  });


  @override Size get preferredSize {

    return (

      const Size.fromHeight (kToolbarHeight + 10)

    );

  }


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ObjectRef <int> tapCount = useRef (0);

    final ObjectRef <int> lastTapMs = useRef (0);


    void onTitleTap () {

      final int now = DateTime.now().millisecondsSinceEpoch;


      if ((now - lastTapMs.value) > 2000) {

        tapCount.value = 0;

      }


      lastTapMs.value = now;

      tapCount.value++;


      if (tapCount.value >= 5) {

        tapCount.value = 0;


        ref.read(easterEggProvider.notifier).state = true;

      }

    }


    void onSwipeLeft () {

      context.methods.openDrawer (context);

    }


    void onSwipeRight () {

      if (context.methods.isCurrentPageActive (context) && !context.methods.isDrawerOpened (context)) {

        context.methods.navigateTo (context, ControlPage.address);

      }

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        onSwipeRight: onSwipeRight,
        child: PreferredSize (
          preferredSize: const Size.fromHeight (kToolbarHeight + 10),
          child: SafeArea (
            bottom: false,
            child: Padding (
              padding: const EdgeInsets.only (
                top: 5
              ),
              child: AppBar (
                leading: const Padding (
                  padding: EdgeInsets.only (
                    left: 16
                  ),
                  child: LeftButton ()
                ),
                automaticallyImplyLeading: false,
                leadingWidth: 56 + 16,
                title: GestureDetector (
                  onTap: onTitleTap,
                  child: const TitleComponent ()
                ),
                centerTitle: true,
                actions: const [
                  RightButton ()
                ],
                actionsPadding: const EdgeInsets.only (
                  right: 16
                ),
                backgroundColor: context.colors.appBarBack,
                bottom: PreferredSize (
                  preferredSize: const Size.fromHeight (2),
                  child: Container (
                    height: 2,
                    color: context.colors.appBarBorder
                  )
                )
              )
            )
          )
        )
      )

    );

  }

}