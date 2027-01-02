// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ru';

  static String m0(num) => "${num}";

  static String m1(num) => "${num}";

  static String m2(address) => "IP: ${address}";

  static String m3(days, hours, minutes, seconds) =>
      "Время работы: ${days} дн ${hours} ч ${minutes} мин ${seconds} сек";

  static String m4(hours, minutes, seconds) =>
      "Время работы: ${hours} ч ${minutes} мин ${seconds} сек";

  static String m5(minutes, seconds) =>
      "Время работы: ${minutes} мин ${seconds} сек";

  static String m6(seconds) => "Время работы: ${seconds} сек";

  static String m7(num) => "Больше (${num})";

  static String m8(num) =>
      "${Intl.plural(num, one: '${num} сервер', few: '${num} сервера', many: '${num} серверов', other: '${num} серверов')}";

  static String m9(num) => "Удалить (${num})";

  static String m10(num) => "Больше (${num})";

  static String m11(num) =>
      "${Intl.plural(num, one: '${num} сервер онлайн', few: '${num} сервера онлайн', many: '${num} серверов онлайн', other: '${num} серверов онлайн')}";

  static String m12(num) =>
      "${Intl.plural(num, one: '${num} сервер', few: '${num} сервера', many: '${num} серверов', other: '${num} серверов')}";

  static String m13(num) => "Удалить (${num})";

  static String m14(num) =>
      "${Intl.plural(num, one: '${num} абонент', few: '${num} абонента', many: '${num} абонентов', other: '${num} абонентов')}";

  static String m15(num) =>
      "Из публичного доступа будет удалено множество подключений (${num}).";

  static String m16(num) =>
      "Из хранилища будет удалено множество подключений (${num}).";

  static String m17(city, country) => "${country}, ${city}";

  static String m18(value) => "${value}%";

  static String m19(value) => "${value} мс";

  static String m20(gigahertz) => "${gigahertz} ГГц";

  static String m21(value) => "${value} Мбит/с";

  static String m22(value) => "${value} dBm";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("Linette"),
    "menuActionsConnection_1": MessageLookupByLibrary.simpleMessage(
      "Подключиться",
    ),
    "menuActionsConnection_2": MessageLookupByLibrary.simpleMessage(
      "Сохранить",
    ),
    "menuActionsUser": MessageLookupByLibrary.simpleMessage("Искать"),
    "menuControllerController_1": MessageLookupByLibrary.simpleMessage("Обход"),
    "menuControllerController_2": MessageLookupByLibrary.simpleMessage(
      "Платформа",
    ),
    "menuControllerController_3": MessageLookupByLibrary.simpleMessage("Обмен"),
    "menuControllerController_4": MessageLookupByLibrary.simpleMessage(
      "Децентрализация",
    ),
    "menuControllerController_5": MessageLookupByLibrary.simpleMessage("Спам"),
    "menuControllerHint": MessageLookupByLibrary.simpleMessage(
      "Цветные индикаторы показывают активность режимов приложения.",
    ),
    "pageControlAppBar": MessageLookupByLibrary.simpleMessage("Управление"),
    "pageControlBodyArsenalBlocksDecentralizationStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Участники:"),
    "pageControlBodyArsenalBlocksDecentralizationStata_1_Value":
        MessageLookupByLibrary.simpleMessage("14k"),
    "pageControlBodyArsenalBlocksDecentralizationStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Стабильность:"),
    "pageControlBodyArsenalBlocksDecentralizationStata_2_Value":
        MessageLookupByLibrary.simpleMessage("71%"),
    "pageControlBodyArsenalBlocksDecentralizationTitle":
        MessageLookupByLibrary.simpleMessage("Децентрализация"),
    "pageControlBodyArsenalBlocksExchangeStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Участники:"),
    "pageControlBodyArsenalBlocksExchangeStata_1_Value":
        MessageLookupByLibrary.simpleMessage("371k"),
    "pageControlBodyArsenalBlocksExchangeStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Стабильность:"),
    "pageControlBodyArsenalBlocksExchangeStata_2_Value":
        MessageLookupByLibrary.simpleMessage("83%"),
    "pageControlBodyArsenalBlocksExchangeTitle":
        MessageLookupByLibrary.simpleMessage("Обмен данными"),
    "pageControlBodyArsenalBlocksSpamStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Участники:"),
    "pageControlBodyArsenalBlocksSpamStata_1_Value":
        MessageLookupByLibrary.simpleMessage("50.3k"),
    "pageControlBodyArsenalBlocksSpamStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Всего атак:"),
    "pageControlBodyArsenalBlocksSpamStata_2_Value":
        MessageLookupByLibrary.simpleMessage("448"),
    "pageControlBodyArsenalBlocksSpamTitle":
        MessageLookupByLibrary.simpleMessage("Спам в РКН"),
    "pageControlBodyConnectionsBlocksPublishedStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Рабочие:"),
    "pageControlBodyConnectionsBlocksPublishedStata_1_Value":
        MessageLookupByLibrary.simpleMessage("47%"),
    "pageControlBodyConnectionsBlocksPublishedStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Абоненты:"),
    "pageControlBodyConnectionsBlocksPublishedStata_2_Value":
        MessageLookupByLibrary.simpleMessage("127"),
    "pageControlBodyConnectionsBlocksPublishedTitle":
        MessageLookupByLibrary.simpleMessage("Опубликованные подключения"),
    "pageControlBodyConnectionsBlocksPublishedValue": m0,
    "pageControlBodyConnectionsBlocksSavedStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Рабочие:"),
    "pageControlBodyConnectionsBlocksSavedStata_1_Value":
        MessageLookupByLibrary.simpleMessage("76%"),
    "pageControlBodyConnectionsBlocksSavedStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Обновлено:"),
    "pageControlBodyConnectionsBlocksSavedStata_2_Value":
        MessageLookupByLibrary.simpleMessage("3 дн назад"),
    "pageControlBodyConnectionsBlocksSavedTitle":
        MessageLookupByLibrary.simpleMessage("Сохраненные подключения"),
    "pageControlBodyConnectionsBlocksSavedValue": m1,
    "pageControlBodySearchFilterOptionsVariantDefault":
        MessageLookupByLibrary.simpleMessage("Нет"),
    "pageControlBodySearchFilterOptions_1":
        MessageLookupByLibrary.simpleMessage("Локация"),
    "pageControlBodySearchFilterOptions_1_Variant_1":
        MessageLookupByLibrary.simpleMessage("Нидерланды"),
    "pageControlBodySearchFilterOptions_1_Variant_2":
        MessageLookupByLibrary.simpleMessage("Финляндия"),
    "pageControlBodySearchFilterOptions_1_Variant_3":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageControlBodySearchFilterOptions_2":
        MessageLookupByLibrary.simpleMessage("Пинг"),
    "pageControlBodySearchFilterOptions_2_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 100 мс"),
    "pageControlBodySearchFilterOptions_2_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 500 мс"),
    "pageControlBodySearchFilterOptions_2_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 2500 мс"),
    "pageControlBodySearchFilterOptions_3":
        MessageLookupByLibrary.simpleMessage("Аптайм"),
    "pageControlBodySearchFilterOptions_3_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 1 ч"),
    "pageControlBodySearchFilterOptions_3_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 24 ч"),
    "pageControlBodySearchFilterOptions_3_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 96 ч"),
    "pageControlBodySearchFilterOptions_4":
        MessageLookupByLibrary.simpleMessage("Цена"),
    "pageControlBodySearchFilterOptions_4_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 5 ₽"),
    "pageControlBodySearchFilterOptions_4_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 15 ₽"),
    "pageControlBodySearchFilterOptions_4_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 25 ₽"),
    "pageControlBodySearchHint": MessageLookupByLibrary.simpleMessage("Поиск"),
    "pageControlBodyTipAction": MessageLookupByLibrary.simpleMessage(
      "Функция платформы отключена.\nИзменить",
    ),
    "pageControlFloatingActionButton": MessageLookupByLibrary.simpleMessage(
      "Опубликовать",
    ),
    "pageDecentralizationAppBar": MessageLookupByLibrary.simpleMessage(
      "Децентрализация",
    ),
    "pageDecentralizationBodyAction": MessageLookupByLibrary.simpleMessage(
      "Настройки функции децентрализации",
    ),
    "pageDecentralizationBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Участники:"),
    "pageDecentralizationBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("14k"),
    "pageDecentralizationBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Стабильность сети:"),
    "pageDecentralizationBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("71%"),
    "pageDecentralizationBodyArsenalGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("Активность сети"),
    "pageDecentralizationBodyHint": MessageLookupByLibrary.simpleMessage(
      "Создание децентрализованной интернет-сети на случай, если интернета вообще нет. Если вы подключены к децентрализованной сети и у кого-то из ее отдаленных членов есть выход в свободный интернет, вы сможете выйти в него через данного посредника, в том числе обновив данные для приложения.",
    ),
    "pageExchangeAppBar": MessageLookupByLibrary.simpleMessage("Обмен"),
    "pageExchangeBodyAction": MessageLookupByLibrary.simpleMessage(
      "Настройки функции обмена",
    ),
    "pageExchangeBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Участники:"),
    "pageExchangeBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("371k"),
    "pageExchangeBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Стабильность пиров:"),
    "pageExchangeBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("83%"),
    "pageExchangeBodyArsenalGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("Активность пиров"),
    "pageExchangeBodyHint": MessageLookupByLibrary.simpleMessage(
      "Приложение может подключаться к распределенной сети, чтобы делиться и получать данные для обходов, обновлений и координации. Это помогает при атаках на сервера платформы или если доступна только внутрирегиональная сеть.",
    ),
    "pageHomeAppBar": MessageLookupByLibrary.simpleMessage("Linette"),
    "pageHomeBodyBottom": MessageLookupByLibrary.simpleMessage(
      "Нет подключения",
    ),
    "pageHomeBodyBottomBar_1": MessageLookupByLibrary.simpleMessage(
      "Подробнее",
    ),
    "pageHomeBodyBottomBar_2": MessageLookupByLibrary.simpleMessage(
      " о сервисе, который создан для обхода ограничений.",
    ),
    "pageHomeBodyCenterGoFinland": MessageLookupByLibrary.simpleMessage(
      "Финляндия  |  tropic_rain",
    ),
    "pageHomeBodyCenterGoGermany": MessageLookupByLibrary.simpleMessage(
      "Германия  |  tropic_rain",
    ),
    "pageHomeBodyCenterGoNetherlands": MessageLookupByLibrary.simpleMessage(
      "Нидерланды  |  tropic_rain",
    ),
    "pageHomeBodyCenterTapToConnect": MessageLookupByLibrary.simpleMessage(
      "Нажмите для запуска системы",
    ),
    "pageHomeBodyCenterTapToDisconnect": MessageLookupByLibrary.simpleMessage(
      "Нажмите для отключения системы",
    ),
    "pageHomeBodyTopConnectionAutoConnecting":
        MessageLookupByLibrary.simpleMessage("Автоподключение"),
    "pageHomeBodyTopConnectionConnected": MessageLookupByLibrary.simpleMessage(
      "Подключение активно",
    ),
    "pageHomeBodyTopConnectionConnecting": MessageLookupByLibrary.simpleMessage(
      "Подключение",
    ),
    "pageHomeBodyTopConnectionNotConnected":
        MessageLookupByLibrary.simpleMessage("Соединение не защищено"),
    "pageHomeBodyTopParametersIpAddress": m2,
    "pageHomeBodyTopParametersIpAddressNotDetermined":
        MessageLookupByLibrary.simpleMessage("Не определен"),
    "pageHomeBodyTopParametersNoConnection":
        MessageLookupByLibrary.simpleMessage("Подключение отсутствует"),
    "pageHomeBodyTopParametersTimerDays": m3,
    "pageHomeBodyTopParametersTimerHours": m4,
    "pageHomeBodyTopParametersTimerMinutes": m5,
    "pageHomeBodyTopParametersTimerSeconds": m6,
    "pageHomeDrawerBottom": MessageLookupByLibrary.simpleMessage(
      "Включение системы при запуске приложения",
    ),
    "pageHomeDrawerCenterAccount": MessageLookupByLibrary.simpleMessage(
      "Аккаунт",
    ),
    "pageHomeDrawerCenterArsenal": MessageLookupByLibrary.simpleMessage(
      "Арсенал",
    ),
    "pageHomeDrawerCenterFeedback": MessageLookupByLibrary.simpleMessage(
      "Обратная связь",
    ),
    "pageHomeDrawerCenterLanguage": MessageLookupByLibrary.simpleMessage(
      "Язык",
    ),
    "pageHomeDrawerCenterNet": MessageLookupByLibrary.simpleMessage(
      "Параметры сети",
    ),
    "pageHomeDrawerCenterWallet": MessageLookupByLibrary.simpleMessage(
      "Кошелек",
    ),
    "pageHomeDrawerTop": MessageLookupByLibrary.simpleMessage("Опции"),
    "pageHomeEasterEgg": MessageLookupByLibrary.simpleMessage(
      "Ура, вы нашли пасхалку! В следующем обновлении будет новая! ✨",
    ),
    "pagePublishedAppBar": MessageLookupByLibrary.simpleMessage(
      "Опубликованное",
    ),
    "pagePublishedBodyAction": MessageLookupByLibrary.simpleMessage(
      "Доход от публикаций",
    ),
    "pagePublishedBodyConnectionsGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("Активность использования"),
    "pagePublishedBodyConnectionsGroupOwnAction": m7,
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Country":
        MessageLookupByLibrary.simpleMessage("Нидерланды"),
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14 мс / ~5 ч"),
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Price":
        MessageLookupByLibrary.simpleMessage("3 рекламы / 29 ₽"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Country":
        MessageLookupByLibrary.simpleMessage("Финляндия"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128 мс / ~3 ч"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 реклама / 15 ₽"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209 мс / 4 мин"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Price":
        MessageLookupByLibrary.simpleMessage("бесплатно"),
    "pagePublishedBodyHint": MessageLookupByLibrary.simpleMessage(
      "Опубликованные подключения становятся доступны всем пользователям платформы. На активность их использования влияет работоспособность в регионах, цена и стабильность подключения.",
    ),
    "pagePublishedBodyLiner": m8,
    "pagePublishedBodyListActionLeft": MessageLookupByLibrary.simpleMessage(
      "Выбрать",
    ),
    "pagePublishedBodyListActionLeftActive":
        MessageLookupByLibrary.simpleMessage("Отмена"),
    "pagePublishedBodyListActionRight": MessageLookupByLibrary.simpleMessage(
      "Удалить все",
    ),
    "pagePublishedBodyListActionRightActive": m9,
    "pagePublishedBodyStats_1_Name": MessageLookupByLibrary.simpleMessage(
      "Рабочие:",
    ),
    "pagePublishedBodyStats_1_Value": MessageLookupByLibrary.simpleMessage(
      "8 из 17 (47%)",
    ),
    "pagePublishedBodyStats_2_Name": MessageLookupByLibrary.simpleMessage(
      "Онлайн:",
    ),
    "pagePublishedBodyStats_2_Value": MessageLookupByLibrary.simpleMessage(
      "15 из 17 (88%)",
    ),
    "pagePublishedBodyStats_3_Name": MessageLookupByLibrary.simpleMessage(
      "Доступность в регионах:",
    ),
    "pagePublishedBodyStats_3_Value": MessageLookupByLibrary.simpleMessage(
      "191 из 298 (64%)",
    ),
    "pagePublishedBodyStats_4_Name": MessageLookupByLibrary.simpleMessage(
      "Абоненты:",
    ),
    "pagePublishedBodyStats_4_Value": MessageLookupByLibrary.simpleMessage(
      "127",
    ),
    "pagePublishedBodyStats_5_Name": MessageLookupByLibrary.simpleMessage(
      "Последнее обновление:",
    ),
    "pagePublishedBodyStats_5_Value": MessageLookupByLibrary.simpleMessage(
      "3 дн назад",
    ),
    "pagePublishedFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "Наверх",
    ),
    "pagePublishedFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "Вернуться",
    ),
    "pageResultsAppBar": MessageLookupByLibrary.simpleMessage("Результаты"),
    "pageResultsBodyConnectionGroupsAction": m10,
    "pageResultsBodyConnectionGroups_1_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Нидерланды"),
    "pageResultsBodyConnectionGroups_1_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14 мс / ~5 ч"),
    "pageResultsBodyConnectionGroups_1_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("3 рекламы / 29 ₽"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Финляндия"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128 мс / ~3 ч"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 реклама / 15 ₽"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209 мс / 4 мин"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Price":
        MessageLookupByLibrary.simpleMessage("бесплатно"),
    "pageResultsBodyConnectionGroups_1_UserName":
        MessageLookupByLibrary.simpleMessage("@fenix_go"),
    "pageResultsBodyConnectionGroups_1_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("75 абонентов"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("25 мс / ~2 ч"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("2 рекламы / 25 ₽"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("101 мс / ~3 ч"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 реклама / 15 ₽"),
    "pageResultsBodyConnectionGroups_2_UserName":
        MessageLookupByLibrary.simpleMessage("@nyan_cat"),
    "pageResultsBodyConnectionGroups_2_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("127 абонентов"),
    "pageResultsBodyLiner": m11,
    "pageResultsBodySearchFilterOptionsVariantDefault":
        MessageLookupByLibrary.simpleMessage("Нет"),
    "pageResultsBodySearchFilterOptions_1":
        MessageLookupByLibrary.simpleMessage("Локация"),
    "pageResultsBodySearchFilterOptions_1_Variant_1":
        MessageLookupByLibrary.simpleMessage("Нидерланды"),
    "pageResultsBodySearchFilterOptions_1_Variant_2":
        MessageLookupByLibrary.simpleMessage("Финляндия"),
    "pageResultsBodySearchFilterOptions_1_Variant_3":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageResultsBodySearchFilterOptions_2":
        MessageLookupByLibrary.simpleMessage("Пинг"),
    "pageResultsBodySearchFilterOptions_2_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 100 мс"),
    "pageResultsBodySearchFilterOptions_2_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 500 мс"),
    "pageResultsBodySearchFilterOptions_2_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 2500 мс"),
    "pageResultsBodySearchFilterOptions_3":
        MessageLookupByLibrary.simpleMessage("Аптайм"),
    "pageResultsBodySearchFilterOptions_3_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 1 ч"),
    "pageResultsBodySearchFilterOptions_3_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 24 ч"),
    "pageResultsBodySearchFilterOptions_3_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 96 ч"),
    "pageResultsBodySearchFilterOptions_4":
        MessageLookupByLibrary.simpleMessage("Цена"),
    "pageResultsBodySearchFilterOptions_4_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 5 ₽"),
    "pageResultsBodySearchFilterOptions_4_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 15 ₽"),
    "pageResultsBodySearchFilterOptions_4_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 25 ₽"),
    "pageResultsBodySearchHint": MessageLookupByLibrary.simpleMessage("Поиск"),
    "pageResultsFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "Наверх",
    ),
    "pageResultsFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "Вернуться",
    ),
    "pageSavedAppBar": MessageLookupByLibrary.simpleMessage("Сохраненное"),
    "pageSavedBodyAction": MessageLookupByLibrary.simpleMessage(
      "Настройки обхода и подключений",
    ),
    "pageSavedBodyConnectionGroups_1_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Нидерланды"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14 мс / ~5 ч"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("3 рекламы / 29 ₽"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Финляндия"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128 мс / ~3 ч"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 реклама / 15 ₽"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209 мс / 4 мин"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Price":
        MessageLookupByLibrary.simpleMessage("бесплатно"),
    "pageSavedBodyConnectionGroups_1_UserName":
        MessageLookupByLibrary.simpleMessage("@fenix_go"),
    "pageSavedBodyConnectionGroups_1_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("75 абонентов"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("25 мс / ~2 ч"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("2 рекламы / 25 ₽"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Германия"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("101 мс / ~3 ч"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 реклама / 15 ₽"),
    "pageSavedBodyConnectionGroups_2_UserName":
        MessageLookupByLibrary.simpleMessage("@nyan_cat"),
    "pageSavedBodyConnectionGroups_2_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("127 абонентов"),
    "pageSavedBodyHint": MessageLookupByLibrary.simpleMessage(
      "При использовании платформы подключения к серверам сохраняются на устройстве в локальном хранилище. Хранилище можно экспортировать и импортировать единым файлом. Также конфигурации можно устанавливать вручную путем ввода данных целевых серверов.",
    ),
    "pageSavedBodyLiner": m12,
    "pageSavedBodyListActionLeft": MessageLookupByLibrary.simpleMessage(
      "Выбрать",
    ),
    "pageSavedBodyListActionLeftActive": MessageLookupByLibrary.simpleMessage(
      "Отмена",
    ),
    "pageSavedBodyListActionRight": MessageLookupByLibrary.simpleMessage(
      "Удалить все",
    ),
    "pageSavedBodyListActionRightActive": m13,
    "pageSavedBodyStats_1_Name": MessageLookupByLibrary.simpleMessage(
      "Рабочие:",
    ),
    "pageSavedBodyStats_1_Value": MessageLookupByLibrary.simpleMessage(
      "32 из 42 (76%)",
    ),
    "pageSavedBodyStats_2_Name": MessageLookupByLibrary.simpleMessage(
      "Онлайн:",
    ),
    "pageSavedBodyStats_2_Value": MessageLookupByLibrary.simpleMessage(
      "21 из 42 (50%)",
    ),
    "pageSavedBodyStats_3_Name": MessageLookupByLibrary.simpleMessage(
      "Последнее обновление:",
    ),
    "pageSavedBodyStats_3_Value": MessageLookupByLibrary.simpleMessage(
      "3 дн назад",
    ),
    "pageSavedFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "Наверх",
    ),
    "pageSavedFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "Вернуться",
    ),
    "pageSpamAppBar": MessageLookupByLibrary.simpleMessage("Спам"),
    "pageSpamBodyAction": MessageLookupByLibrary.simpleMessage(
      "Настройки функции спама",
    ),
    "pageSpamBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Участники:"),
    "pageSpamBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("50.3k"),
    "pageSpamBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Предыдущая волна:"),
    "pageSpamBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("12:00"),
    "pageSpamBodyArsenalGraphBlockStata_3_Name":
        MessageLookupByLibrary.simpleMessage("Следующая волна:"),
    "pageSpamBodyArsenalGraphBlockStata_3_Value":
        MessageLookupByLibrary.simpleMessage("21:00"),
    "pageSpamBodyArsenalGraphBlockStata_4_Name":
        MessageLookupByLibrary.simpleMessage("Совершено спам-атак:"),
    "pageSpamBodyArsenalGraphBlockStata_4_Value":
        MessageLookupByLibrary.simpleMessage("448"),
    "pageSpamBodyArsenalGraphBlockTitle": MessageLookupByLibrary.simpleMessage(
      "Активность атак",
    ),
    "pageSpamBodyHint": MessageLookupByLibrary.simpleMessage(
      "Каждое устройство, на котором установлен Linette, может выступать в роли спаммера на почты блокираторов интернета (РКН, Яндекс и др.). Так можно достучаться до государства и добиться отмены несправедливых мер.",
    ),
    "pageWelcomeBodyBottomChangeLanguage": MessageLookupByLibrary.simpleMessage(
      "Изменить язык",
    ),
    "pageWelcomeBodyBottomGo": MessageLookupByLibrary.simpleMessage("Поехали!"),
    "pageWelcomeBodyCenterCarouselFunctionality":
        MessageLookupByLibrary.simpleMessage("💙 Функциональность 🩵"),
    "pageWelcomeBodyCenterCarouselMindfulness":
        MessageLookupByLibrary.simpleMessage("💜 Осмысленность 🩷"),
    "pageWelcomeBodyCenterCarouselOpenness":
        MessageLookupByLibrary.simpleMessage("🧡 Открытость 💛"),
    "pageWelcomeBodyTopSubtitle": MessageLookupByLibrary.simpleMessage(
      "План по спасению мира",
    ),
    "pageWelcomeBodyTopTitle": MessageLookupByLibrary.simpleMessage(
      " Linette ",
    ),
    "pageWelcomeBodyTopTitleDot": MessageLookupByLibrary.simpleMessage("•"),
    "windowAccountDataActionLeft": MessageLookupByLibrary.simpleMessage(
      "Отмена",
    ),
    "windowAccountDataActionRight": MessageLookupByLibrary.simpleMessage(
      "Готово",
    ),
    "windowAccountDataBodyAvaChangerHint": MessageLookupByLibrary.simpleMessage(
      "Изменить",
    ),
    "windowAccountDataBodyTextFieldHint": MessageLookupByLibrary.simpleMessage(
      "id",
    ),
    "windowAccountDataBodyTextFieldText": MessageLookupByLibrary.simpleMessage(
      "nyan_cat",
    ),
    "windowAccountDataTitle": MessageLookupByLibrary.simpleMessage(
      "Изменение данных",
    ),
    "windowAccountEnteredAction": MessageLookupByLibrary.simpleMessage(
      "Готово",
    ),
    "windowAccountEnteredBodyActionsDeleteAccount":
        MessageLookupByLibrary.simpleMessage("Удалить аккаунт"),
    "windowAccountEnteredBodyActionsLogOut":
        MessageLookupByLibrary.simpleMessage("Выйти"),
    "windowAccountEnteredBodyActionsPublishedConnections":
        MessageLookupByLibrary.simpleMessage("Опубликованные подключения"),
    "windowAccountEnteredBodyActionsSavedConnections":
        MessageLookupByLibrary.simpleMessage("Сохраненные подключения"),
    "windowAccountEnteredBodyUserName": MessageLookupByLibrary.simpleMessage(
      "@nyan_cat",
    ),
    "windowAccountEnteredBodyUserUsersNum": m14,
    "windowAccountEnteredTitle": MessageLookupByLibrary.simpleMessage(
      "Аккаунт",
    ),
    "windowAccountNotEnteredAction": MessageLookupByLibrary.simpleMessage(
      "Далее",
    ),
    "windowAccountNotEnteredBodyHint_1": MessageLookupByLibrary.simpleMessage(
      "Или",
    ),
    "windowAccountNotEnteredBodyHint_2": MessageLookupByLibrary.simpleMessage(
      "Войти через Google",
    ),
    "windowAccountNotEnteredBodyTextFieldHintLogin":
        MessageLookupByLibrary.simpleMessage("Логин"),
    "windowAccountNotEnteredBodyTextFieldHintPassword":
        MessageLookupByLibrary.simpleMessage("Пароль"),
    "windowAccountNotEnteredBodyTitle": MessageLookupByLibrary.simpleMessage(
      "Вход / Регистрация",
    ),
    "windowAccountNotEnteredTitle": MessageLookupByLibrary.simpleMessage(
      "Аккаунт",
    ),
    "windowArsenalAction": MessageLookupByLibrary.simpleMessage("Готово"),
    "windowArsenalBodySectionsBypassAction_1":
        MessageLookupByLibrary.simpleMessage(
          "Просмотреть и редактировать сохраненные подключения",
        ),
    "windowArsenalBodySectionsBypassAction_2":
        MessageLookupByLibrary.simpleMessage("Импортировать подключения"),
    "windowArsenalBodySectionsBypassAction_3":
        MessageLookupByLibrary.simpleMessage("Экспортировать подключения"),
    "windowArsenalBodySectionsBypassAction_4":
        MessageLookupByLibrary.simpleMessage(
          "Включение системы при запуске приложения",
        ),
    "windowArsenalBodySectionsBypassInstruction":
        MessageLookupByLibrary.simpleMessage(
          "При использовании платформы подключения к серверам сохраняются на устройстве в локальном хранилище. Хранилище можно экспортировать и импортировать единым файлом. Также конфигурации можно устанавливать вручную путем ввода данных целевых серверов.\n\nФункция обхода использует накопленные подключения, чтобы устранять сетевые блокировки. Если не остается рабочих конфигураций, их можно брать из платформы.",
        ),
    "windowArsenalBodySectionsBypassTitle":
        MessageLookupByLibrary.simpleMessage("Обход"),
    "windowArsenalBodySectionsDecentralizationInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Создание децентрализованной интернет-сети на случай, если интернета вообще нет. Если вы подключены к децентрализованной сети и у кого-то из ее отдаленных членов есть выход в свободный интернет, вы сможете выйти в него через данного посредника, в том числе обновив данные для приложения.",
        ),
    "windowArsenalBodySectionsDecentralizationTitle":
        MessageLookupByLibrary.simpleMessage("Децентрализация"),
    "windowArsenalBodySectionsExchangeInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Приложение может подключаться к распределенной сети, чтобы делиться и получать данные для обходов, обновлений и координации. Это помогает при атаках на сервера платформы или если доступна только внутрирегиональная сеть.",
        ),
    "windowArsenalBodySectionsExchangeTitle":
        MessageLookupByLibrary.simpleMessage("Обмен"),
    "windowArsenalBodySectionsPlatformAction_1":
        MessageLookupByLibrary.simpleMessage(
          "Сохранять использованные подключения",
        ),
    "windowArsenalBodySectionsPlatformAction_2":
        MessageLookupByLibrary.simpleMessage(
          "Удалять некачественные подключения",
        ),
    "windowArsenalBodySectionsPlatformAction_3":
        MessageLookupByLibrary.simpleMessage(
          "Отключаться от платформы при высокой нагрузке",
        ),
    "windowArsenalBodySectionsPlatformInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Провайдеры (разработчики) публикуют на платформе собственные подключения - свободно или за плату (деньги или реклама). При подключении и настройке платформы на устройстве сохраняются новые подключения, согласно их работоспособности и рейтингу провайдера.",
        ),
    "windowArsenalBodySectionsPlatformTitle":
        MessageLookupByLibrary.simpleMessage("Платформа"),
    "windowArsenalBodySectionsSpamAction_1_1":
        MessageLookupByLibrary.simpleMessage("Тип письма"),
    "windowArsenalBodySectionsSpamAction_1_2_1":
        MessageLookupByLibrary.simpleMessage("Коллективное"),
    "windowArsenalBodySectionsSpamAction_1_2_2":
        MessageLookupByLibrary.simpleMessage("Свое"),
    "windowArsenalBodySectionsSpamAction_2_1":
        MessageLookupByLibrary.simpleMessage("Содержание письма"),
    "windowArsenalBodySectionsSpamAction_2_2_1":
        MessageLookupByLibrary.simpleMessage("Письмо 1"),
    "windowArsenalBodySectionsSpamAction_2_2_2":
        MessageLookupByLibrary.simpleMessage("Письмо 2"),
    "windowArsenalBodySectionsSpamAction_3_1":
        MessageLookupByLibrary.simpleMessage("Способ отправки"),
    "windowArsenalBodySectionsSpamAction_3_2_1":
        MessageLookupByLibrary.simpleMessage("Синхронно"),
    "windowArsenalBodySectionsSpamAction_3_2_2":
        MessageLookupByLibrary.simpleMessage("Случайно"),
    "windowArsenalBodySectionsSpamInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Каждое устройство, на котором установлен Linette, может выступать в роли спаммера на почты блокираторов интернета (РКН, Яндекс и др.). Благодаря механизмам платформы, обмена и децентрализации устройства могут координироваться и отправлять письма (делать спам-атаки) синхронно. Так можно достучаться до государства и добиться отмены несправедливых мер. Так миллионы людей могут выразить свое мнение с большей вероятностью на успех.\n\nСодержание письма можно менять - оно может быть коллективным или собственным.",
        ),
    "windowArsenalBodySectionsSpamTitle": MessageLookupByLibrary.simpleMessage(
      "Спам",
    ),
    "windowArsenalBodyTabsBypass": MessageLookupByLibrary.simpleMessage(
      "Обход",
    ),
    "windowArsenalBodyTabsDecentralization":
        MessageLookupByLibrary.simpleMessage("Децентрализация"),
    "windowArsenalBodyTabsExchange": MessageLookupByLibrary.simpleMessage(
      "Обмен",
    ),
    "windowArsenalBodyTabsPlatform": MessageLookupByLibrary.simpleMessage(
      "Платформа",
    ),
    "windowArsenalBodyTabsSpam": MessageLookupByLibrary.simpleMessage("Спам"),
    "windowArsenalTitle": MessageLookupByLibrary.simpleMessage(
      "Арсенал приложения",
    ),
    "windowConfirmAccountDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("Отмена"),
    "windowConfirmAccountDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Удалить (1/2)"),
    "windowConfirmAccountDeleteBody": MessageLookupByLibrary.simpleMessage(
      "Ваш аккаунт со всеми данными, включая денежные счета, будет безвозвратно удален. Логины на всех устройствах станут недействительны.",
    ),
    "windowConfirmAccountDeleteTitle": MessageLookupByLibrary.simpleMessage(
      "Подтвердите",
    ),
    "windowConfirmAccountLogOutActionLeft":
        MessageLookupByLibrary.simpleMessage("Отмена"),
    "windowConfirmAccountLogOutActionRight":
        MessageLookupByLibrary.simpleMessage("Выйти"),
    "windowConfirmAccountLogOutBody": MessageLookupByLibrary.simpleMessage(
      "Будет произведен выход из профиля. Логин на устройстве сохранится.",
    ),
    "windowConfirmAccountLogOutTitle": MessageLookupByLibrary.simpleMessage(
      "Подтвердите",
    ),
    "windowConfirmPublishedConnectionsDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("Отмена"),
    "windowConfirmPublishedConnectionsDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Удалить"),
    "windowConfirmPublishedConnectionsDeleteBody": m15,
    "windowConfirmPublishedConnectionsDeleteTitle":
        MessageLookupByLibrary.simpleMessage("Подтвердите"),
    "windowConfirmSavedConnectionsDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("Отмена"),
    "windowConfirmSavedConnectionsDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Удалить"),
    "windowConfirmSavedConnectionsDeleteBody": m16,
    "windowConfirmSavedConnectionsDeleteTitle":
        MessageLookupByLibrary.simpleMessage("Подтвердите"),
    "windowEnsureAccountDeleteActionLeft": MessageLookupByLibrary.simpleMessage(
      "Отмена",
    ),
    "windowEnsureAccountDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Да, удалить"),
    "windowEnsureAccountDeleteBody": MessageLookupByLibrary.simpleMessage(
      "Вы действительно хотите навсегда удалить свой аккаунт?",
    ),
    "windowEnsureAccountDeleteTitle": MessageLookupByLibrary.simpleMessage(
      "Подтвердите",
    ),
    "windowFeedbackAction": MessageLookupByLibrary.simpleMessage("Ок"),
    "windowFeedbackBody_1": MessageLookupByLibrary.simpleMessage(
      "Новости сервиса публикуются в ",
    ),
    "windowFeedbackBody_2": MessageLookupByLibrary.simpleMessage(
      "официальном Telegram-канале",
    ),
    "windowFeedbackBody_2_Link": MessageLookupByLibrary.simpleMessage(
      "https://t.me/LinetteTelegramChannel",
    ),
    "windowFeedbackBody_3": MessageLookupByLibrary.simpleMessage("."),
    "windowFeedbackTitle": MessageLookupByLibrary.simpleMessage(
      "Обратная связь",
    ),
    "windowHintAction": MessageLookupByLibrary.simpleMessage("Ок"),
    "windowHintBody": MessageLookupByLibrary.simpleMessage(
      "Если вы сталкиваетесь с проблемами доступа к удаленным ресурсам или хотите сохранить конфиденциальность личных данных в небезопасной сети, одним из решений может стать надежное VPN соединение.\n\nVPN (Virtual Private Network) - технология межсетевой коммуникации для создания безопасных виртуальных каналов связи. Шифруемые данные трафика защищены криптографическими методами так, что злоумышленнику при перехвате на их дешифровку потребуются миллионы и миллионы лет.\n\nПомимо VPN существует множество иных способов обезопасить себя в сети, например сетевые прокси или изменение IP адреса. Почти каждый из них разделяет принципы работы VPN, а также имеет ряд отдельных протоколов связи, разработанных для лучшей работы в определенных сценариях (корпоративные, персональные решения или иные специфические области).\n\nНесмотря на свои широкие возможности, такие технологии основаны на простых математических принципах и несложны в реализации. При желании, вы можете развернуть свой собственный VPN сервер или настроить приватный прокси - это лучший способ сохранить контроль и приватность ваших данных.\n\nLinette - такой же сетевой провайдер, каким вы можете стать для самих себя, если внимательно изучите кибербезопасность и основы программирования.\n\nПомните: никто не может ощутить информацию физически, но кто угодно может воплотить любую идею, основанную на этой информации.",
    ),
    "windowHintTitle": MessageLookupByLibrary.simpleMessage(
      "Для чего создано это приложение?",
    ),
    "windowLanguageAction": MessageLookupByLibrary.simpleMessage("Готово"),
    "windowLanguageBodyChinese": MessageLookupByLibrary.simpleMessage(
      "Китайский",
    ),
    "windowLanguageBodyChineseNative": MessageLookupByLibrary.simpleMessage(
      "中文",
    ),
    "windowLanguageBodyEnglish": MessageLookupByLibrary.simpleMessage(
      "Английский",
    ),
    "windowLanguageBodyEnglishNative": MessageLookupByLibrary.simpleMessage(
      "English",
    ),
    "windowLanguageBodyRussian": MessageLookupByLibrary.simpleMessage(
      "Русский",
    ),
    "windowLanguageBodyRussianNative": MessageLookupByLibrary.simpleMessage(
      "Русский",
    ),
    "windowLanguageTitle": MessageLookupByLibrary.simpleMessage(
      "Язык приложения",
    ),
    "windowNetAction": MessageLookupByLibrary.simpleMessage("Ок"),
    "windowNetBodyParametersBlock_1_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Активное соединение:"),
    "windowNetBodyParametersBlock_1_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Мобильная сеть:"),
    "windowNetBodyParametersBlock_1_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Оператор связи:"),
    "windowNetBodyParametersBlock_1_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Выход в интернет:"),
    "windowNetBodyParametersBlock_1_Title":
        MessageLookupByLibrary.simpleMessage("Статус подключения"),
    "windowNetBodyParametersBlock_2_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("SSID:"),
    "windowNetBodyParametersBlock_2_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("BSSID:"),
    "windowNetBodyParametersBlock_2_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Диапазон частот:"),
    "windowNetBodyParametersBlock_2_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Номер сетевого канала:"),
    "windowNetBodyParametersBlock_2_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("RSSI:"),
    "windowNetBodyParametersBlock_2_Parameter_6_Stata":
        MessageLookupByLibrary.simpleMessage("Скорость соединения:"),
    "windowNetBodyParametersBlock_2_Title":
        MessageLookupByLibrary.simpleMessage("Параметры Wi-Fi сети"),
    "windowNetBodyParametersBlock_3_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Локальный IPv4-адрес:"),
    "windowNetBodyParametersBlock_3_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Локальный IPv6-адрес:"),
    "windowNetBodyParametersBlock_3_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Внешний IP-адрес:"),
    "windowNetBodyParametersBlock_3_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Маска подсети:"),
    "windowNetBodyParametersBlock_3_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("Основной шлюз:"),
    "windowNetBodyParametersBlock_3_Parameter_6_Stata":
        MessageLookupByLibrary.simpleMessage("Интерфейс связи:"),
    "windowNetBodyParametersBlock_3_Title":
        MessageLookupByLibrary.simpleMessage("IP-адресация и маршрутизация"),
    "windowNetBodyParametersBlock_4_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("DNS-серверы:"),
    "windowNetBodyParametersBlock_4_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Статус Private DNS:"),
    "windowNetBodyParametersBlock_4_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Поставщик DNS:"),
    "windowNetBodyParametersBlock_4_Title":
        MessageLookupByLibrary.simpleMessage("Система доменных имен"),
    "windowNetBodyParametersBlock_5_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Статус VPN-соединения:"),
    "windowNetBodyParametersBlock_5_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Имя VPN-интерфейса:"),
    "windowNetBodyParametersBlock_5_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Системный прокси:"),
    "windowNetBodyParametersBlock_5_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Локация:"),
    "windowNetBodyParametersBlock_5_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("Тип IP-адреса:"),
    "windowNetBodyParametersBlock_5_Title":
        MessageLookupByLibrary.simpleMessage("Контроль обхода и ограничений"),
    "windowNetBodyParametersBlock_6_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Пинг:"),
    "windowNetBodyParametersBlock_6_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Потеря пакетов:"),
    "windowNetBodyParametersBlock_6_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("MTU:"),
    "windowNetBodyParametersBlock_6_Title":
        MessageLookupByLibrary.simpleMessage("Метрики качества сети"),
    "windowNetConnectionTypeEthernet": MessageLookupByLibrary.simpleMessage(
      "Ethernet",
    ),
    "windowNetConnectionTypeMobile": MessageLookupByLibrary.simpleMessage(
      "Мобильная сеть",
    ),
    "windowNetConnectionTypeNone": MessageLookupByLibrary.simpleMessage("Нет"),
    "windowNetConnectionTypeOther": MessageLookupByLibrary.simpleMessage(
      "Другое",
    ),
    "windowNetConnectionTypeVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "windowNetConnectionTypeWifi": MessageLookupByLibrary.simpleMessage(
      "Wi-Fi",
    ),
    "windowNetDnsProviderAuto": MessageLookupByLibrary.simpleMessage(
      "Автоматически",
    ),
    "windowNetInternetAvailable": MessageLookupByLibrary.simpleMessage(
      "Есть доступ",
    ),
    "windowNetInternetUnavailable": MessageLookupByLibrary.simpleMessage(
      "Нет доступа",
    ),
    "windowNetIpTypeDatacenter": MessageLookupByLibrary.simpleMessage(
      "Дата-центр",
    ),
    "windowNetIpTypeMobile": MessageLookupByLibrary.simpleMessage(
      "Мобильная сеть",
    ),
    "windowNetIpTypeProxy": MessageLookupByLibrary.simpleMessage("Прокси"),
    "windowNetIpTypeRegular": MessageLookupByLibrary.simpleMessage("Обычный"),
    "windowNetIpTypeTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "windowNetIpTypeVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "windowNetLocation": m17,
    "windowNetPacketLoss": m18,
    "windowNetPing": m19,
    "windowNetPrivateDnsAuto": MessageLookupByLibrary.simpleMessage(
      "Включен DoT (авто)",
    ),
    "windowNetPrivateDnsOff": MessageLookupByLibrary.simpleMessage("Отключен"),
    "windowNetPrivateDnsStrict": MessageLookupByLibrary.simpleMessage(
      "Включен DoT (строгий)",
    ),
    "windowNetProxyNone": MessageLookupByLibrary.simpleMessage(
      "Не используется",
    ),
    "windowNetQualityMeasuring": MessageLookupByLibrary.simpleMessage(
      "Измерение...",
    ),
    "windowNetQualityRefreshAction": MessageLookupByLibrary.simpleMessage(
      "Обновить метрики",
    ),
    "windowNetTelephonyPermissionAction": MessageLookupByLibrary.simpleMessage(
      "Разрешить доступ к данным мобильной сети",
    ),
    "windowNetTitle": MessageLookupByLibrary.simpleMessage("Параметры сети"),
    "windowNetValueUnknown": MessageLookupByLibrary.simpleMessage("—"),
    "windowNetVpnActive": MessageLookupByLibrary.simpleMessage("Активно"),
    "windowNetVpnInactive": MessageLookupByLibrary.simpleMessage("Неактивно"),
    "windowNetWifiBand": m20,
    "windowNetWifiLinkSpeed": m21,
    "windowNetWifiLocationAction": MessageLookupByLibrary.simpleMessage(
      "Включить геолокацию",
    ),
    "windowNetWifiPermissionAction": MessageLookupByLibrary.simpleMessage(
      "Разрешить доступ к данным Wi-Fi",
    ),
    "windowNetWifiRssi": m22,
    "windowNoConnectionAction": MessageLookupByLibrary.simpleMessage("Ок"),
    "windowNoConnectionBody": MessageLookupByLibrary.simpleMessage(
      "Подключитесь к интернету через мобильную сеть, Wi-Fi или Ethernet.",
    ),
    "windowNoConnectionBodyOnAutomaticConnection":
        MessageLookupByLibrary.simpleMessage(
          "Автозапуск не сработал. Подключитесь к интернету через мобильную сеть, Wi-Fi или Ethernet.",
        ),
    "windowNoConnectionTitle": MessageLookupByLibrary.simpleMessage(
      "Подключение отсутствует",
    ),
    "windowPublicationActionLeft": MessageLookupByLibrary.simpleMessage(
      "Отмена",
    ),
    "windowPublicationActionRight": MessageLookupByLibrary.simpleMessage(
      "Опубликовать",
    ),
    "windowPublicationBodyAction_1_1": MessageLookupByLibrary.simpleMessage(
      "Импортировать подключение",
    ),
    "windowPublicationBodyAction_1_2": MessageLookupByLibrary.simpleMessage(
      "Тип подключения",
    ),
    "windowPublicationBodyAction_1_2_1": MessageLookupByLibrary.simpleMessage(
      "VPN | OpenVPN",
    ),
    "windowPublicationBodyAction_1_2_2": MessageLookupByLibrary.simpleMessage(
      "VPN | VLESS",
    ),
    "windowPublicationBodyAction_1_3": MessageLookupByLibrary.simpleMessage(
      "Регион",
    ),
    "windowPublicationBodyAction_1_3_1": MessageLookupByLibrary.simpleMessage(
      "Нидерланды",
    ),
    "windowPublicationBodyAction_1_3_2": MessageLookupByLibrary.simpleMessage(
      "Финляндия",
    ),
    "windowPublicationBodyAction_1_3_3": MessageLookupByLibrary.simpleMessage(
      "Германия",
    ),
    "windowPublicationBodyAction_2_1": MessageLookupByLibrary.simpleMessage(
      "Реклама",
    ),
    "windowPublicationBodyAction_2_1_1": MessageLookupByLibrary.simpleMessage(
      "1 / дн",
    ),
    "windowPublicationBodyAction_2_1_2": MessageLookupByLibrary.simpleMessage(
      "2 / дн",
    ),
    "windowPublicationBodyAction_2_1_3": MessageLookupByLibrary.simpleMessage(
      "3 / дн",
    ),
    "windowPublicationBodyAction_2_2": MessageLookupByLibrary.simpleMessage(
      "Средства",
    ),
    "windowPublicationBodyAction_2_2_1": MessageLookupByLibrary.simpleMessage(
      "10 ₽ / дн",
    ),
    "windowPublicationBodyAction_2_2_2": MessageLookupByLibrary.simpleMessage(
      "25 ₽ / дн",
    ),
    "windowPublicationBodyAction_2_2_3": MessageLookupByLibrary.simpleMessage(
      "50 ₽ / дн",
    ),
    "windowPublicationBodyTextFieldHint": MessageLookupByLibrary.simpleMessage(
      "Ключ",
    ),
    "windowPublicationBodyTitle_1": MessageLookupByLibrary.simpleMessage(
      "Добавление",
    ),
    "windowPublicationBodyTitle_2": MessageLookupByLibrary.simpleMessage(
      "Цена",
    ),
    "windowPublicationTitle": MessageLookupByLibrary.simpleMessage(
      "Публикация",
    ),
    "windowWalletAction": MessageLookupByLibrary.simpleMessage("Готово"),
    "windowWalletBalanceActionAccumulate": MessageLookupByLibrary.simpleMessage(
      "Накопить рекламу",
    ),
    "windowWalletBalanceActionTopUp": MessageLookupByLibrary.simpleMessage(
      "Пополнить счет",
    ),
    "windowWalletBalanceTableBottomAmount":
        MessageLookupByLibrary.simpleMessage("⏳ ~3 дн"),
    "windowWalletBalanceTableBottomDescription":
        MessageLookupByLibrary.simpleMessage("Время использования"),
    "windowWalletBalanceTableTopLeftAmount":
        MessageLookupByLibrary.simpleMessage("💵 150 ₽"),
    "windowWalletBalanceTableTopLeftDescription":
        MessageLookupByLibrary.simpleMessage("Средства"),
    "windowWalletBalanceTableTopRightAmount":
        MessageLookupByLibrary.simpleMessage("📢 3"),
    "windowWalletBalanceTableTopRightDescription":
        MessageLookupByLibrary.simpleMessage("Реклама"),
    "windowWalletBalanceTitle": MessageLookupByLibrary.simpleMessage("Баланс"),
    "windowWalletIncomeActionWithdraw": MessageLookupByLibrary.simpleMessage(
      "Вывести средства",
    ),
    "windowWalletIncomeTableTopLeftAmount":
        MessageLookupByLibrary.simpleMessage("💵 7558 ₽"),
    "windowWalletIncomeTableTopLeftDescription":
        MessageLookupByLibrary.simpleMessage("Накоплено"),
    "windowWalletIncomeTableTopRightAmount":
        MessageLookupByLibrary.simpleMessage("💵 ~109 ₽"),
    "windowWalletIncomeTableTopRightDescription":
        MessageLookupByLibrary.simpleMessage("В день"),
    "windowWalletIncomeTitle": MessageLookupByLibrary.simpleMessage("Доход"),
    "windowWalletTitle": MessageLookupByLibrary.simpleMessage("Кошелек"),
  };
}
