// Settings module

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';



enum SpamLetterType {

  collective,
  individual

}



enum SpamLetterTemplate {

  first,
  second

}



enum SpamLetterSendingMethod {

  synchronous,
  random

}



class AppSettings {

  final bool isBypassEnabled;
  final bool isPlatformEnabled;
  final bool isExchangeEnabled;
  final bool isDecentralizationEnabled;
  final bool isSpamEnabled;
  final bool doAutoStartOnLaunch;
  final bool doAutoTogglePlatform;
  final bool doAutoSaveUsedConnections;
  final bool doAutoDeleteBadConnections;
  final SpamLetterType spamLetterType;
  final SpamLetterTemplate spamLetterTemplate;
  final SpamLetterSendingMethod spamLetterSendingMethod;


  const AppSettings ({
    this.isBypassEnabled = true,
    this.isPlatformEnabled = true,
    this.isExchangeEnabled = false,
    this.isDecentralizationEnabled = false,
    this.isSpamEnabled = false,
    this.doAutoStartOnLaunch = false,
    this.doAutoTogglePlatform = false,
    this.doAutoSaveUsedConnections = true,
    this.doAutoDeleteBadConnections = false,
    this.spamLetterType = SpamLetterType.collective,
    this.spamLetterTemplate = SpamLetterTemplate.first,
    this.spamLetterSendingMethod = SpamLetterSendingMethod.synchronous
  });


  AppSettings copyWith ({
    bool? isBypassEnabled,
    bool? isPlatformEnabled,
    bool? isExchangeEnabled,
    bool? isDecentralizationEnabled,
    bool? isSpamEnabled,
    bool? doAutoStartOnLaunch,
    bool? doAutoTogglePlatform,
    bool? doAutoSaveUsedConnections,
    bool? doAutoDeleteBadConnections,
    SpamLetterType? spamLetterType,
    SpamLetterTemplate? spamLetterTemplate,
    SpamLetterSendingMethod? spamLetterSendingMethod
  }) {

    return (

      AppSettings (
        isBypassEnabled: isBypassEnabled ?? this.isBypassEnabled,
        isPlatformEnabled: isPlatformEnabled ?? this.isPlatformEnabled,
        isExchangeEnabled: isExchangeEnabled ?? this.isExchangeEnabled,
        isDecentralizationEnabled: isDecentralizationEnabled ?? this.isDecentralizationEnabled,
        isSpamEnabled: isSpamEnabled ?? this.isSpamEnabled,
        doAutoStartOnLaunch: doAutoStartOnLaunch ?? this.doAutoStartOnLaunch,
        doAutoTogglePlatform: doAutoTogglePlatform ?? this.doAutoTogglePlatform,
        doAutoSaveUsedConnections: doAutoSaveUsedConnections ?? this.doAutoSaveUsedConnections,
        doAutoDeleteBadConnections: doAutoDeleteBadConnections ?? this.doAutoDeleteBadConnections,
        spamLetterType: spamLetterType ?? this.spamLetterType,
        spamLetterTemplate: spamLetterTemplate ?? this.spamLetterTemplate,
        spamLetterSendingMethod: spamLetterSendingMethod ?? this.spamLetterSendingMethod
      )

    );

  }


  Map <String, Object?> toJson () => {
    'isBypassEnabled': isBypassEnabled,
    'isPlatformEnabled': isPlatformEnabled,
    'isExchangeEnabled': isExchangeEnabled,
    'isDecentralizationEnabled': isDecentralizationEnabled,
    'isSpamEnabled': isSpamEnabled,
    'doAutoStartOnLaunch': doAutoStartOnLaunch,
    'doAutoTogglePlatform': doAutoTogglePlatform,
    'doAutoSaveUsedConnections': doAutoSaveUsedConnections,
    'doAutoDeleteBadConnections': doAutoDeleteBadConnections,
    'spamLetterType': spamLetterType.name,
    'spamLetterTemplate': spamLetterTemplate.name,
    'spamLetterSendingMethod': spamLetterSendingMethod.name
  };


  factory AppSettings.fromJson (Map <String, Object?> json) {

    return (

      AppSettings (
        isBypassEnabled: (json ['isBypassEnabled'] as bool?) ?? false,
        isPlatformEnabled: (json ['isPlatformEnabled'] as bool?) ?? false,
        isExchangeEnabled: (json ['isExchangeEnabled'] as bool?) ?? false,
        isDecentralizationEnabled: (json ['isDecentralizationEnabled'] as bool?) ?? false,
        isSpamEnabled: (json ['isSpamEnabled'] as bool?) ?? false,
        doAutoStartOnLaunch: (json ['doAutoStartOnLaunch'] as bool?) ?? false,
        doAutoTogglePlatform: (json ['doAutoTogglePlatform'] as bool?) ?? false,
        doAutoSaveUsedConnections: (json ['doAutoSaveUsedConnections'] as bool?) ?? false,
        doAutoDeleteBadConnections: (json ['doAutoDeleteBadConnections'] as bool?) ?? false,
        spamLetterType: _enumByName (SpamLetterType.values, json ['spamLetterType'], SpamLetterType.collective),
        spamLetterTemplate: _enumByName (SpamLetterTemplate.values, json ['spamLetterTemplate'], SpamLetterTemplate.first),
        spamLetterSendingMethod: _enumByName (SpamLetterSendingMethod.values, json ['spamLetterSendingMethod'], SpamLetterSendingMethod.synchronous)
      )

    );

  }

}



class SettingsStorage {

  static const String _key = 'settings';


  Future <AppSettings> load () async {

    final SharedPreferences prefs = await SharedPreferences.getInstance ();


    final String? raw = prefs.getString (_key);


    if (raw == null) {

      return const AppSettings ();

    }


    try {

      return AppSettings.fromJson (jsonDecode (raw) as Map <String, Object?>);

    }

    catch (_) {

      return const AppSettings ();

    }

  }


  Future <void> save (AppSettings settings) async {

    final SharedPreferences prefs = await SharedPreferences.getInstance ();


    await prefs.setString (_key, jsonEncode (settings.toJson ()));

  }

}



T _enumByName <T extends Enum> (List <T> values, Object? name, T fallback) {

  return (

    values.firstWhere (
      (value) => value.name == name,
      orElse: () => fallback
    )

  );

}