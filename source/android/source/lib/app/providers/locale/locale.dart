// Locale state provider

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:linette/app/localizations/generated/l10n.dart';



const String localeDefault = 'en';



final AsyncNotifierProvider <LocaleNotifier, String> localeProvider = AsyncNotifierProvider (LocaleNotifier.new);



class LocaleNotifier extends AsyncNotifier <String> {

  bool _isChanging = false;


  @override Future <String> build () async {

    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance ();


    final String locale = sharedPreferences.getString ('locale') ?? getSystemLocale () ?? localeDefault;

    await Texts.load (Locale (locale));


    return locale;

  }


  static String? getSystemLocale () {

    final Locale? systemLocale = WidgetsBinding.instance.platformDispatcher.locales.firstOrNull;


    if (systemLocale != null) {

      final bool isSupported = Texts.delegate.supportedLocales.any ((locale) => (locale.languageCode == systemLocale.languageCode));

      if (isSupported) {

        return systemLocale.languageCode;

      }

    }


    return null;

  }


  Future <void> changeState (String locale) async {

    if (_isChanging || (locale == state.valueOrNull)) {

      return;

    }


    _isChanging = true;

    ref.read(localeTransitionProvider.notifier).start();


    try {

      await Future.delayed (localeChangeStartDelay);

      ref.read(localeVeilProvider.notifier).show();

      await Future.delayed (localeVeilDuration);


      final SharedPreferences sharedPreferences = await SharedPreferences.getInstance ();

      await Texts.load (Locale (locale));

      await sharedPreferences.setString ('locale', locale);

      state = AsyncValue.data (locale);


      await WidgetsBinding.instance.endOfFrame;

    }

    finally {

      ref.read(localeVeilProvider.notifier).hide();


      await Future.delayed (localeVeilDuration);


      ref.read(localeTransitionProvider.notifier).end();


      _isChanging = false;

    }

  }
}



const Duration localeChangeStartDelay = Duration (milliseconds: 150);

const Duration localeVeilDuration = Duration (milliseconds: 300);



final NotifierProvider <LocaleVeilNotifier, bool> localeVeilProvider = NotifierProvider (LocaleVeilNotifier.new);



class LocaleVeilNotifier extends Notifier <bool> {

  @override bool build () {

    return false;

  }


  void show () {

    state = true;

  }


  void hide () {

    state = false;

  }

}



final NotifierProvider <LocaleTransitionNotifier, bool> localeTransitionProvider = NotifierProvider (LocaleTransitionNotifier.new);



class LocaleTransitionNotifier extends Notifier <bool> {

  @override bool build () {

    return false;

  }


  void start () {

    state = true;

  }


  void end () {

    state = false;

  }

}