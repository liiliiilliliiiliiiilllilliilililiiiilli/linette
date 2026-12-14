// Control page - Floating action button component

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/publish/publish.dart';
import 'package:linette/app/widgets/button/button.dart';
import 'package:linette/app/widgets/button/models/icon/icon.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';



class FloatingActionButtonComponent extends StatelessWidget {

  const FloatingActionButtonComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    Future <void> onPress () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      await context.methods.openWindow (
        context,
        container,
        window: const PublishWindow ()
      );

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: ButtonComponent (
          context.texts.pageControlFloatingActionButton,
          onPress: onPress,
          iconsInner: ButtonIcons (
            left: ButtonIcon (context.icons.buttonFloatingActionControl)
          )
        )
      )

    );

  }

}