// Welcome page - Body - Main - Card

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



class CardComponent extends HookWidget {

  final List <String> frames;
  final String caption;


  const CardComponent (
    this.frames,
    this.caption, {
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <int> frame = useState (0);


    useEffect (() {

      final Timer timer = Timer.periodic (const Duration (milliseconds: 150), (_) {

        frame.value = ((frame.value + 1) % frames.length);

      });


      return () => timer.cancel ();

    }, [frames]);


    return (

      Column (
        children: [
          Expanded (
            child: SvgPicture.asset (
              frames [frame.value],
              width: 250,
              height: 250,
              colorFilter: ColorFilter.mode (
                context.colors.caruselCardIcon,
                BlendMode.srcIn
              )
            )
          ),
          const SizedBox (
            height: 12
          ),
          Text (
            caption,
            textAlign: TextAlign.center,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: context.colors.caruselCardText
            )
          )
        ]
      )

    );

  }

}