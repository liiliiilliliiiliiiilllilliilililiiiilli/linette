// Window wrapper global widget

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/actionsfreeze/actionsfreeze.dart';
import 'package:linette/app/providers/locale/locale.dart';
import 'package:linette/app/widgets/keyboardshift/keyboardshift.dart';



class WindowWrapper extends ConsumerWidget {

  final Widget child;


  const WindowWrapper ({
    super.key,
    required this.child
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final bool? actionsFreezeState = ref.watch(actionsFreezeProvider).valueOrNull;

    final bool transitioning = ref.watch (localeTransitionProvider);


    return (

      PopScope (
        canPop: !transitioning,
        child: AbsorbPointer (
          absorbing: actionsFreezeState ?? false,
          child: KeyboardShift (
            hasStatusBarDarkening: false,
            child: child
          )
        )
      )

    );

  }

}