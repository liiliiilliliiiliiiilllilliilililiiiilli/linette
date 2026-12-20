// Home page - Body - Main - Status - Parameters

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Parameters extends HookConsumerWidget {

  const Parameters ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);


    final bool isConnected = (status == ConnectionStatus.connected);


    final ValueNotifier <int> seconds = useState (0);


    // Секундомер:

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


    // Форматирование длительности:

    final int totalSeconds = seconds.value;

    final int days = (totalSeconds ~/ 86400);
    final int hours = ((totalSeconds % 86400) ~/ 3600);
    final int minutes = ((totalSeconds % 3600) ~/ 60);
    final int secs = (totalSeconds % 60);


    final String text;


    if (days > 0) {

      text = context.texts.pageHomeBodyTopParametersDays (days, hours, minutes, secs);

    }

    else if (hours > 0) {

      text = context.texts.pageHomeBodyTopParametersHours (hours, minutes, secs);

    }

    else if (minutes > 0) {

      text = context.texts.pageHomeBodyTopParametersMinutes (minutes, secs);

    }

    else {

      text = context.texts.pageHomeBodyTopParametersSeconds (secs);

    }


    return (

      Text (
        text,
        style: TextStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 18,
          height: 1,
          color: context.colors.statusParameters
        )
      )

    );

  }

}