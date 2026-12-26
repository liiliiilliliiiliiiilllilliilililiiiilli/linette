// Theme state provider

import 'dart:ui';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';



enum AppTheme {

  darkGreenRegular,
  lightGreenRegular,
  darkGreenHalloween,
  lightGreenHalloween,
  darkGreenNewYear,
  lightGreenNewYear,
  darkGreenValentine,
  lightGreenValentine,
  darkGreenEaster,
  lightGreenEaster

}



enum AppThemeBrightness {

  darkGreen,
  lightGreen

}



enum AppThemeSeason {

  regular,
  halloween,
  newYear,
  valentine,
  easter

}



const AppTheme themeDefault = AppTheme.darkGreenRegular;



final AsyncNotifierProvider <ThemeNotifier, AppTheme> themeProvider = AsyncNotifierProvider (ThemeNotifier.new);



class ThemeNotifier extends AsyncNotifier <AppTheme> {

  @override Future <AppTheme> build () async {

    final AppThemeBrightness themeBase = await getSavedThemeBase () ?? getSystemThemeBase ();

    final AppThemeSeason themeSeason = getThemeSeason ();


    final AppTheme theme = switch ((themeBase, themeSeason)) {

      (AppThemeBrightness.darkGreen, AppThemeSeason.regular) => AppTheme.darkGreenRegular,
      (AppThemeBrightness.lightGreen, AppThemeSeason.regular) => AppTheme.lightGreenRegular,
      (AppThemeBrightness.darkGreen, AppThemeSeason.halloween) => AppTheme.darkGreenHalloween,
      (AppThemeBrightness.lightGreen, AppThemeSeason.halloween) => AppTheme.lightGreenHalloween,
      (AppThemeBrightness.darkGreen, AppThemeSeason.newYear) => AppTheme.darkGreenNewYear,
      (AppThemeBrightness.lightGreen, AppThemeSeason.newYear) => AppTheme.lightGreenNewYear,
      (AppThemeBrightness.darkGreen, AppThemeSeason.valentine) => AppTheme.darkGreenValentine,
      (AppThemeBrightness.lightGreen, AppThemeSeason.valentine) => AppTheme.lightGreenValentine,
      (AppThemeBrightness.darkGreen, AppThemeSeason.easter) => AppTheme.darkGreenEaster,
      (AppThemeBrightness.lightGreen, AppThemeSeason.easter) => AppTheme.lightGreenEaster

    };


    return theme;

  }


  static AppThemeBrightness getSystemThemeBase () {

    final AppThemeBrightness themeBase = (PlatformDispatcher.instance.platformBrightness == Brightness.dark)
      ? AppThemeBrightness.darkGreen
      : AppThemeBrightness.lightGreen;


    return themeBase;

  }


  static Future <AppThemeBrightness?> getSavedThemeBase () async {

    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance ();


    final String? savedTheme = sharedPreferences.getString ('theme');


    for (final AppThemeBrightness option in AppThemeBrightness.values) {

      if (savedTheme == option.name) {

        return option;

      }

    }


    return null;

  }


  AppThemeSeason getThemeSeason () {

    bool isEasterDate (DateTime current) {

      DateTime getEasterDate () {

        final DateTime easterDate;

        final int year = DateTime.now().year;


        // Алгоритм Гаусса для юлианского календаря с переводом на григорианский календарь:

        final int a = (year % 4);
        final int b = (year % 7);
        final int c = (year % 19);
        final int d = ((19 * c + 15) % 30);
        final int e = ((2 * a + 4 * b - d + 34) % 7);
        final int month = ((d + e + 114) ~/ 31);
        final int day = (((d + e + 114) % 31) + 1);


        // Добавление разницы в 13 дней между календарями (актуально для 20 – 21 века):

        easterDate = DateTime(year, month, day).add(const Duration(days: 13));


        return easterDate;

      }


      final bool isEasterDate;

      final DateTime easterDate = getEasterDate ();

      final DateTime start = DateTime(easterDate.year, easterDate.month, easterDate.day).subtract(const Duration (days: 4));
      final DateTime end = DateTime(easterDate.year, easterDate.month, easterDate.day).add(const Duration (days: 2, hours: 23, minutes: 59));

      isEasterDate = (current.isAfter (start) && current.isBefore (end));


      return isEasterDate;

    }


    final AppThemeSeason themeSeason;


    final DateTime date = DateTime.now ();


    if (((date.month == 10) && (date.day >= 25)) || ((date.month == 11) && (date.day <= 2))) {  // Хэллоуин (25.10 - 2.11)

      themeSeason = AppThemeSeason.halloween;

    }

    else if (((date.month == 12) && (date.day >= 20)) || ((date.month == 1) && (date.day <= 10))) {  // Новый год (20.12 - 10.01)

      themeSeason = AppThemeSeason.newYear;

    }

    else if (((date.month == 2) && (date.day >= 7)) || ((date.month == 2) && (date.day <= 15))) {  // День святого Валентина (7.02 - 15.02)

      themeSeason = AppThemeSeason.valentine;

    }

    else if (isEasterDate (date)) {  // Пасха (определяется алгоритмически)

      themeSeason = AppThemeSeason.easter;

    }

    else {  // Обычный день

      themeSeason = AppThemeSeason.regular;

    }


    return themeSeason;

  }


  Future <void> changeState (AppThemeBrightness themeBase) async {

    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance ();


    final AppThemeSeason themeSeason = getThemeSeason ();


    final AppTheme theme = switch ((themeBase, themeSeason)) {

      (AppThemeBrightness.darkGreen, AppThemeSeason.regular) => AppTheme.darkGreenRegular,
      (AppThemeBrightness.lightGreen, AppThemeSeason.regular) => AppTheme.lightGreenRegular,
      (AppThemeBrightness.darkGreen, AppThemeSeason.halloween) => AppTheme.darkGreenHalloween,
      (AppThemeBrightness.lightGreen, AppThemeSeason.halloween) => AppTheme.lightGreenHalloween,
      (AppThemeBrightness.darkGreen, AppThemeSeason.newYear) => AppTheme.darkGreenNewYear,
      (AppThemeBrightness.lightGreen, AppThemeSeason.newYear) => AppTheme.lightGreenNewYear,
      (AppThemeBrightness.darkGreen, AppThemeSeason.valentine) => AppTheme.darkGreenValentine,
      (AppThemeBrightness.lightGreen, AppThemeSeason.valentine) => AppTheme.lightGreenValentine,
      (AppThemeBrightness.darkGreen, AppThemeSeason.easter) => AppTheme.darkGreenEaster,
      (AppThemeBrightness.lightGreen, AppThemeSeason.easter) => AppTheme.lightGreenEaster

    };


    await sharedPreferences.setString ('theme', themeBase.name);

    state = AsyncValue.data (theme);

  }

}