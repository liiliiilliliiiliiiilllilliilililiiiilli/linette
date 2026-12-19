// Settings provider

import 'dart:async';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/settings/settings.dart';



final AsyncNotifierProvider <SettingsNotifier, AppSettings> settingsProvider = AsyncNotifierProvider (SettingsNotifier.new);



class SettingsNotifier extends AsyncNotifier <AppSettings> {

  SettingsNotifier ([this._initial]);


  final AppSettings? _initial;

  final SettingsStorage _storage = SettingsStorage ();


  @override FutureOr <AppSettings> build () {

    final AppSettings? initial = _initial;


    if (initial != null) {

      return initial;

    }


    return _storage.load ();

  }


  Future <void> apply (AppSettings Function (AppSettings) change) async {

    final AppSettings current = state.valueOrNull ?? const AppSettings ();

    final AppSettings next = change (current);


    state = AsyncData (next);


    await _storage.save (next);

  }

}