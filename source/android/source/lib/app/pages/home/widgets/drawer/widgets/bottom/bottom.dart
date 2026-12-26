// Home page - Drawer - Bottom

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class Bottom extends HookConsumerWidget {

  const Bottom ({
    super.key
  });


  @override build (BuildContext context, WidgetRef ref) {

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);

    final bool doAutoStartOnLaunch = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.doAutoStartOnLaunch ?? false));

    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoStartOnLaunch: !s.doAutoStartOnLaunch));

    }


    void onPressSwitch () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoStartOnLaunch: !s.doAutoStartOnLaunch));

    }


    bool isInDeadZone (double localY) {

      const double componentHeight = 80;
      const double deadZoneHeight = 9.5;


      final bool isInDeadZone = (localY > (componentHeight - deadZoneHeight));


      return isInDeadZone;

    }


    void onTapDown (TapDownDetails details) {

      if (!isInDeadZone (details.localPosition.dy)) {

        isPressed.value = true;

      }

    }


    void onTapUp (TapUpDetails details) {

      isPressed.value = false;

      if (!isInDeadZone (details.localPosition.dy)) {

        onPress ();

      }

    }


    void onPanDown (DragDownDetails details) {

      if (!isInDeadZone (details.localPosition.dy)) {

        isPressed.value = true;

      }

    }


    final double translationYValue = isPressed.value
      ? -1
      : 0;


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        onTapDown: onTapDown,
        onTapUp: onTapUp,
        onPanDown: onPanDown,
        child: Container (
          alignment: Alignment.bottomLeft,
          height: 80,
          padding: const EdgeInsets.symmetric (
            horizontal: 20,
            vertical: 16
          ),
          decoration: BoxDecoration (
            border: Border (
              top: BorderSide (
                width: 2,
                color: context.colors.drawerBottomBarBorder
              )
            ),
            color: context.colors.drawerBottomBarBack
          ),
          child: PresserAnimator (
            isPressed: isPressed,
            scaleRate: 0.975,
            child: AnimatedContainer (
              duration: const Duration (
                milliseconds: 80
              ),
              transform: Matrix4.translationValues (0, translationYValue, 0),
              child: Row (
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded (
                    child: Text (
                      context.texts.pageHomeDrawerBottom,
                      softWrap: true,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle (
                        fontFamily: context.fonts.archivo,
                        fontWeight: FontWeight.w600,
                        fontSize: 15.75,
                        color: context.colors.drawerBottomBarText
                      )
                    )
                  ),
                  IgnorePointer (
                    ignoring: true,
                    child: Checkbox (
                      value: doAutoStartOnLaunch,
                      onChanged: (change) => onPressSwitch (),
                      checkColor: context.colors.checkVote,
                      activeColor: context.colors.checkFill
                    )
                  )
                ]
              )
            )
          )
        )
      )

    );

  }

}