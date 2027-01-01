// Home page - Body - Main - Status - Parameters - Ip address

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/ipaddress/ipaddress.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class IpAddress extends ConsumerWidget {

  final double scale;


  const IpAddress ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final String? address = ref.watch(ipAddressProvider (IpAddressScope.public)).valueOrNull;


    final String text = context.texts.pageHomeBodyTopParametersIpAddress (address ?? context.texts.pageHomeBodyTopParametersIpAddressNotDetermined);


    return (

      AnimatedSwitcher (
        duration: const Duration (
          milliseconds: 300
        ),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: Text (
          text,
          key: ValueKey (text),
          maxLines: 1,
          softWrap: false,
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
      )

    );

  }

}