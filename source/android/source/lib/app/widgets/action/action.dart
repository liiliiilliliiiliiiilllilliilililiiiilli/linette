// Action global widget

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';



class ActionComponent extends ConsumerWidget {

  final String text;
  final void Function ()? onPress;


  const ActionComponent (
    this.text, {
    super.key,
    this.onPress
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    return (

      Container (
        width: double.infinity,
        padding: const EdgeInsets.symmetric (
          horizontal: 12
        ),
        child: Column (
          spacing: 12,
          children: [
            TextButtonComponent (
              text,
              isExpanded: true,
              onPress: onPress,
              icons: TextButtonIcons (
                right: TextButtonIcon (
                  context.icons.buttonAppBarBack,
                  size: 13.5
                )
              )
            )
          ]
        )
      )

    );

  }

}