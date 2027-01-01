// Home page - Body - Main - Status - Parameters - Timer

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class TimerComponent extends HookConsumerWidget {

  final double scale;


  const TimerComponent ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);


    final ValueNotifier <int> seconds = useState (0);


    final bool isConnected = (status == ConnectionStatus.connected);


    useEffect (() {

      if (!isConnected) {

        final Timer resetTimer = Timer (const Duration (milliseconds: 250), () {  // Задержка должна совпадать с animated opacity в status

          seconds.value = 0;

        });


        return () {

          resetTimer.cancel ();

        };

      }


      seconds.value = 0;


      final Timer timer = Timer.periodic (const Duration (seconds: 1), (_) {

        seconds.value++;

      });


      return () {

        timer.cancel ();

      };

    }, [isConnected]);


    final int days = (seconds.value ~/ 86400);
    final int hours = ((seconds.value % 86400) ~/ 3600);
    final int minutes = ((seconds.value % 3600) ~/ 60);
    final int secs = (seconds.value % 60);


    final String text;


    if (days > 0) {

      text = context.texts.pageHomeBodyTopParametersTimerDays (days, hours, minutes, secs);

    }

    else if (hours > 0) {

      text = context.texts.pageHomeBodyTopParametersTimerHours (hours, minutes, secs);

    }

    else if (minutes > 0) {

      text = context.texts.pageHomeBodyTopParametersTimerMinutes (minutes, secs);

    }

    else {

      text = context.texts.pageHomeBodyTopParametersTimerSeconds (secs);

    }


    return (

      Text (
        text,
        strutStyle: StrutStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 18.5 * scale,
          height: 1,
          forceStrutHeight: true
        ),
        style: TextStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 18.5 * scale,
          height: 1,
          color: context.colors.statusParameters
        )
      )

    );

  }

}