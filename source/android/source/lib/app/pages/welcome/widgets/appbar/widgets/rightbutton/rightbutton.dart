// Welcome page - App bar - Right button

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/theme/theme.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/appbarbutton/appbarbutton.dart';
import 'package:linette/app/widgets/appbarbutton/models/icon/icon.dart';
import 'package:linette/app/widgets/appbarbutton/models/shape/shape.dart';



class RightButton extends ConsumerWidget {

  const RightButton ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final AppTheme? themeState = ref.watch(themeProvider).valueOrNull;


    void onPress () {

      switch (themeState) {

        case AppTheme.darkGreenRegular:

          context.methods.changeTheme (ref, AppThemeBrightness.lightGreen);

          break;

        case AppTheme.lightGreenRegular:

          context.methods.changeTheme (ref, AppThemeBrightness.darkGreen);

          break;

        case AppTheme.darkGreenHalloween:

          context.methods.changeTheme (ref, AppThemeBrightness.lightGreen);

          break;

        case AppTheme.lightGreenHalloween:

          context.methods.changeTheme (ref, AppThemeBrightness.darkGreen);

          break;

        case AppTheme.darkGreenNewYear:

          context.methods.changeTheme (ref, AppThemeBrightness.lightGreen);

          break;

        case AppTheme.lightGreenNewYear:

          context.methods.changeTheme (ref, AppThemeBrightness.darkGreen);

          break;


        case AppTheme.darkGreenValentine:

          context.methods.changeTheme (ref, AppThemeBrightness.lightGreen);

          break;

        case AppTheme.lightGreenValentine:

          context.methods.changeTheme (ref, AppThemeBrightness.darkGreen);

          break;


        case AppTheme.darkGreenEaster:

          context.methods.changeTheme (ref, AppThemeBrightness.lightGreen);

          break;

        case AppTheme.lightGreenEaster:

          context.methods.changeTheme (ref, AppThemeBrightness.darkGreen);

          break;

        default:

          context.methods.changeTheme (ref, AppThemeBrightness.darkGreen);

          break;

      }

    }


    return (

      AppBarButton (
        onPress: onPress,
        shape: AppBarButtonShape.circle,
        icon: AppBarButtonIcon (context.icons.buttonAppBarTheme)
      )

    );

  }

}