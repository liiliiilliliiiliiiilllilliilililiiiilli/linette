// Control page - Body - Tip

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'widgets/action/action.dart';



class Tip extends ConsumerWidget {

  const Tip ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final bool isPlatformEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isPlatformEnabled ?? false));


    return (

      (isPlatformEnabled) ? (
        const SizedBox.shrink ()
      ) : (
        const ActionComponent ()
      )

    );

  }

}