// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(num) => "${num}";

  static String m1(num) => "${num}";

  static String m2(address) => "IP: ${address}";

  static String m3(days, hours, minutes, seconds) =>
      "Uptime: ${days} d ${hours} h ${minutes} min ${seconds} sec";

  static String m4(hours, minutes, seconds) =>
      "Uptime: ${hours} h ${minutes} min ${seconds} sec";

  static String m5(minutes, seconds) => "Uptime: ${minutes} min ${seconds} sec";

  static String m6(seconds) => "Uptime: ${seconds} sec";

  static String m7(num) => "More (${num})";

  static String m8(num) =>
      "${Intl.plural(num, one: '${num} server', other: '${num} servers')}";

  static String m9(num) => "Delete (${num})";

  static String m10(num) => "More (${num})";

  static String m11(num) =>
      "${Intl.plural(num, one: '${num} server online', other: '${num} servers online')}";

  static String m12(num) =>
      "${Intl.plural(num, one: '${num} server', other: '${num} servers')}";

  static String m13(num) => "Delete (${num})";

  static String m14(num) =>
      "${Intl.plural(num, one: '${num} subscriber', other: '${num} subscribers')}";

  static String m15(num) =>
      "Multiple connections (${num}) will be deleted from public access.";

  static String m16(num) =>
      "Multiple connections (${num}) will be deleted from storage.";

  static String m17(city, country) => "${city}, ${country}";

  static String m18(value) => "${value}%";

  static String m19(value) => "${value} ms";

  static String m20(gigahertz) => "${gigahertz} GHz";

  static String m21(value) => "${value} Mbps";

  static String m22(value) => "${value} dBm";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("Linette"),
    "menuActionsConnection_1": MessageLookupByLibrary.simpleMessage("Connect"),
    "menuActionsConnection_2": MessageLookupByLibrary.simpleMessage("Save"),
    "menuActionsUser": MessageLookupByLibrary.simpleMessage("Search"),
    "menuControllerController_1": MessageLookupByLibrary.simpleMessage(
      "Bypass",
    ),
    "menuControllerController_2": MessageLookupByLibrary.simpleMessage(
      "Platform",
    ),
    "menuControllerController_3": MessageLookupByLibrary.simpleMessage(
      "Exchange",
    ),
    "menuControllerController_4": MessageLookupByLibrary.simpleMessage(
      "Decentralization",
    ),
    "menuControllerController_5": MessageLookupByLibrary.simpleMessage("Spam"),
    "menuControllerHint": MessageLookupByLibrary.simpleMessage(
      "Colored indicators show the activity of app modes.",
    ),
    "pageControlAppBar": MessageLookupByLibrary.simpleMessage("Control panel"),
    "pageControlBodyArsenalBlocksDecentralizationStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Participants:"),
    "pageControlBodyArsenalBlocksDecentralizationStata_1_Value":
        MessageLookupByLibrary.simpleMessage("14k"),
    "pageControlBodyArsenalBlocksDecentralizationStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Stability:"),
    "pageControlBodyArsenalBlocksDecentralizationStata_2_Value":
        MessageLookupByLibrary.simpleMessage("71%"),
    "pageControlBodyArsenalBlocksDecentralizationTitle":
        MessageLookupByLibrary.simpleMessage("Decentralization"),
    "pageControlBodyArsenalBlocksExchangeStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Participants:"),
    "pageControlBodyArsenalBlocksExchangeStata_1_Value":
        MessageLookupByLibrary.simpleMessage("371k"),
    "pageControlBodyArsenalBlocksExchangeStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Stability:"),
    "pageControlBodyArsenalBlocksExchangeStata_2_Value":
        MessageLookupByLibrary.simpleMessage("83%"),
    "pageControlBodyArsenalBlocksExchangeTitle":
        MessageLookupByLibrary.simpleMessage("Data Exchange"),
    "pageControlBodyArsenalBlocksSpamStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Participants:"),
    "pageControlBodyArsenalBlocksSpamStata_1_Value":
        MessageLookupByLibrary.simpleMessage("50.3k"),
    "pageControlBodyArsenalBlocksSpamStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Total attacks:"),
    "pageControlBodyArsenalBlocksSpamStata_2_Value":
        MessageLookupByLibrary.simpleMessage("448"),
    "pageControlBodyArsenalBlocksSpamTitle":
        MessageLookupByLibrary.simpleMessage("RKN Spam"),
    "pageControlBodyConnectionsBlocksPublishedStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Working:"),
    "pageControlBodyConnectionsBlocksPublishedStata_1_Value":
        MessageLookupByLibrary.simpleMessage("47%"),
    "pageControlBodyConnectionsBlocksPublishedStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Subscribers:"),
    "pageControlBodyConnectionsBlocksPublishedStata_2_Value":
        MessageLookupByLibrary.simpleMessage("127"),
    "pageControlBodyConnectionsBlocksPublishedTitle":
        MessageLookupByLibrary.simpleMessage("Published connections"),
    "pageControlBodyConnectionsBlocksPublishedValue": m0,
    "pageControlBodyConnectionsBlocksSavedStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Working:"),
    "pageControlBodyConnectionsBlocksSavedStata_1_Value":
        MessageLookupByLibrary.simpleMessage("76%"),
    "pageControlBodyConnectionsBlocksSavedStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Updated:"),
    "pageControlBodyConnectionsBlocksSavedStata_2_Value":
        MessageLookupByLibrary.simpleMessage("3 d ago"),
    "pageControlBodyConnectionsBlocksSavedTitle":
        MessageLookupByLibrary.simpleMessage("Saved connections"),
    "pageControlBodyConnectionsBlocksSavedValue": m1,
    "pageControlBodySearchFilterOptionsVariantDefault":
        MessageLookupByLibrary.simpleMessage("None"),
    "pageControlBodySearchFilterOptions_1":
        MessageLookupByLibrary.simpleMessage("Location"),
    "pageControlBodySearchFilterOptions_1_Variant_1":
        MessageLookupByLibrary.simpleMessage("Netherlands"),
    "pageControlBodySearchFilterOptions_1_Variant_2":
        MessageLookupByLibrary.simpleMessage("Finland"),
    "pageControlBodySearchFilterOptions_1_Variant_3":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageControlBodySearchFilterOptions_2":
        MessageLookupByLibrary.simpleMessage("Ping"),
    "pageControlBodySearchFilterOptions_2_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 100 ms"),
    "pageControlBodySearchFilterOptions_2_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 500 ms"),
    "pageControlBodySearchFilterOptions_2_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 2500 ms"),
    "pageControlBodySearchFilterOptions_3":
        MessageLookupByLibrary.simpleMessage("Uptime"),
    "pageControlBodySearchFilterOptions_3_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 1 h"),
    "pageControlBodySearchFilterOptions_3_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 24 h"),
    "pageControlBodySearchFilterOptions_3_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 96 h"),
    "pageControlBodySearchFilterOptions_4":
        MessageLookupByLibrary.simpleMessage("Price"),
    "pageControlBodySearchFilterOptions_4_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 5 ₽"),
    "pageControlBodySearchFilterOptions_4_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 15 ₽"),
    "pageControlBodySearchFilterOptions_4_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 25 ₽"),
    "pageControlBodySearchHint": MessageLookupByLibrary.simpleMessage("Search"),
    "pageControlBodyTipAction": MessageLookupByLibrary.simpleMessage(
      "Platform feature is disabled.\nChange",
    ),
    "pageControlFloatingActionButton": MessageLookupByLibrary.simpleMessage(
      "Publish",
    ),
    "pageDecentralizationAppBar": MessageLookupByLibrary.simpleMessage(
      "Decentralization",
    ),
    "pageDecentralizationBodyAction": MessageLookupByLibrary.simpleMessage(
      "Decentralization feature settings",
    ),
    "pageDecentralizationBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Participants:"),
    "pageDecentralizationBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("14k"),
    "pageDecentralizationBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Network stability:"),
    "pageDecentralizationBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("71%"),
    "pageDecentralizationBodyArsenalGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("Network activity"),
    "pageDecentralizationBodyHint": MessageLookupByLibrary.simpleMessage(
      "Creating a decentralized internet network in case there is no internet access at all. If you are connected to the decentralized network and one of its remote members has access to the open internet, you can reach it through that intermediary, including updating app data.",
    ),
    "pageExchangeAppBar": MessageLookupByLibrary.simpleMessage("Exchange"),
    "pageExchangeBodyAction": MessageLookupByLibrary.simpleMessage(
      "Exchange feature settings",
    ),
    "pageExchangeBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Participants:"),
    "pageExchangeBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("371k"),
    "pageExchangeBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Peer stability:"),
    "pageExchangeBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("83%"),
    "pageExchangeBodyArsenalGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("Peer activity"),
    "pageExchangeBodyHint": MessageLookupByLibrary.simpleMessage(
      "The app can connect to a distributed network to share and receive data for circumvention, updates, and coordination. This helps during attacks on platform servers or when only an intraregional network is available.",
    ),
    "pageHomeAppBar": MessageLookupByLibrary.simpleMessage("Linette"),
    "pageHomeBodyBottom": MessageLookupByLibrary.simpleMessage("No connection"),
    "pageHomeBodyBottomBar_1": MessageLookupByLibrary.simpleMessage(
      "Read more",
    ),
    "pageHomeBodyBottomBar_2": MessageLookupByLibrary.simpleMessage(
      " about the service, built to bypass restrictions.",
    ),
    "pageHomeBodyCenterGoFinland": MessageLookupByLibrary.simpleMessage(
      "Finland  |  tropic_rain",
    ),
    "pageHomeBodyCenterGoGermany": MessageLookupByLibrary.simpleMessage(
      "Germany  |  tropic_rain",
    ),
    "pageHomeBodyCenterGoNetherlands": MessageLookupByLibrary.simpleMessage(
      "Netherlands  |  tropic_rain",
    ),
    "pageHomeBodyCenterTapToConnect": MessageLookupByLibrary.simpleMessage(
      "Tap to start the system",
    ),
    "pageHomeBodyCenterTapToDisconnect": MessageLookupByLibrary.simpleMessage(
      "Tap to stop the system",
    ),
    "pageHomeBodyTopConnectionAutoConnecting":
        MessageLookupByLibrary.simpleMessage("Autoconnecting"),
    "pageHomeBodyTopConnectionConnected": MessageLookupByLibrary.simpleMessage(
      "Connection is active",
    ),
    "pageHomeBodyTopConnectionConnecting": MessageLookupByLibrary.simpleMessage(
      "Connecting",
    ),
    "pageHomeBodyTopConnectionNotConnected":
        MessageLookupByLibrary.simpleMessage("Connection is not secure"),
    "pageHomeBodyTopParametersIpAddress": m2,
    "pageHomeBodyTopParametersIpAddressNotDetermined":
        MessageLookupByLibrary.simpleMessage("Not determined"),
    "pageHomeBodyTopParametersNoConnection":
        MessageLookupByLibrary.simpleMessage("No connection"),
    "pageHomeBodyTopParametersTimerDays": m3,
    "pageHomeBodyTopParametersTimerHours": m4,
    "pageHomeBodyTopParametersTimerMinutes": m5,
    "pageHomeBodyTopParametersTimerSeconds": m6,
    "pageHomeDrawerBottom": MessageLookupByLibrary.simpleMessage(
      "Start the system on app launch",
    ),
    "pageHomeDrawerCenterAccount": MessageLookupByLibrary.simpleMessage(
      "Account",
    ),
    "pageHomeDrawerCenterArsenal": MessageLookupByLibrary.simpleMessage(
      "Arsenal",
    ),
    "pageHomeDrawerCenterFeedback": MessageLookupByLibrary.simpleMessage(
      "Feedback",
    ),
    "pageHomeDrawerCenterLanguage": MessageLookupByLibrary.simpleMessage(
      "Language",
    ),
    "pageHomeDrawerCenterNet": MessageLookupByLibrary.simpleMessage(
      "Network parameters",
    ),
    "pageHomeDrawerCenterWallet": MessageLookupByLibrary.simpleMessage(
      "Wallet",
    ),
    "pageHomeDrawerTop": MessageLookupByLibrary.simpleMessage("Options"),
    "pageHomeEasterEgg": MessageLookupByLibrary.simpleMessage(
      "Hooray, you found the easter egg! A new one will be in the next update! ✨",
    ),
    "pagePublishedAppBar": MessageLookupByLibrary.simpleMessage("Published"),
    "pagePublishedBodyAction": MessageLookupByLibrary.simpleMessage(
      "Publication revenue",
    ),
    "pagePublishedBodyConnectionsGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("Usage activity"),
    "pagePublishedBodyConnectionsGroupOwnAction": m7,
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Country":
        MessageLookupByLibrary.simpleMessage("Netherlands"),
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14 ms / ~5 h"),
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Price":
        MessageLookupByLibrary.simpleMessage("3 ads / 29 ₽"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Country":
        MessageLookupByLibrary.simpleMessage("Finland"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128 ms / ~3 h"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 ad / 15 ₽"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209 ms / 4 min"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Price":
        MessageLookupByLibrary.simpleMessage("free"),
    "pagePublishedBodyHint": MessageLookupByLibrary.simpleMessage(
      "Published connections become available to all platform users. Their usage is affected by regional availability, price, and connection stability.",
    ),
    "pagePublishedBodyLiner": m8,
    "pagePublishedBodyListActionLeft": MessageLookupByLibrary.simpleMessage(
      "Select",
    ),
    "pagePublishedBodyListActionLeftActive":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "pagePublishedBodyListActionRight": MessageLookupByLibrary.simpleMessage(
      "Delete all",
    ),
    "pagePublishedBodyListActionRightActive": m9,
    "pagePublishedBodyStats_1_Name": MessageLookupByLibrary.simpleMessage(
      "Working:",
    ),
    "pagePublishedBodyStats_1_Value": MessageLookupByLibrary.simpleMessage(
      "8 of 17 (47%)",
    ),
    "pagePublishedBodyStats_2_Name": MessageLookupByLibrary.simpleMessage(
      "Online:",
    ),
    "pagePublishedBodyStats_2_Value": MessageLookupByLibrary.simpleMessage(
      "15 of 17 (88%)",
    ),
    "pagePublishedBodyStats_3_Name": MessageLookupByLibrary.simpleMessage(
      "Regional availability:",
    ),
    "pagePublishedBodyStats_3_Value": MessageLookupByLibrary.simpleMessage(
      "191 of 298 (64%)",
    ),
    "pagePublishedBodyStats_4_Name": MessageLookupByLibrary.simpleMessage(
      "Subscribers:",
    ),
    "pagePublishedBodyStats_4_Value": MessageLookupByLibrary.simpleMessage(
      "127",
    ),
    "pagePublishedBodyStats_5_Name": MessageLookupByLibrary.simpleMessage(
      "Last update:",
    ),
    "pagePublishedBodyStats_5_Value": MessageLookupByLibrary.simpleMessage(
      "3 d ago",
    ),
    "pagePublishedFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "Top",
    ),
    "pagePublishedFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "Return",
    ),
    "pageResultsAppBar": MessageLookupByLibrary.simpleMessage("Results"),
    "pageResultsBodyConnectionGroupsAction": m10,
    "pageResultsBodyConnectionGroups_1_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Netherlands"),
    "pageResultsBodyConnectionGroups_1_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14 ms / ~5 h"),
    "pageResultsBodyConnectionGroups_1_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("3 ads / 29 ₽"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Finland"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128 ms / ~3 h"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 ad / 15 ₽"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209 ms / 4 min"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Price":
        MessageLookupByLibrary.simpleMessage("free"),
    "pageResultsBodyConnectionGroups_1_UserName":
        MessageLookupByLibrary.simpleMessage("@fenix_go"),
    "pageResultsBodyConnectionGroups_1_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("75 subscribers"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("25 ms / ~2 h"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("2 ads / 25 ₽"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("101 ms / ~3 h"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 ad / 15 ₽"),
    "pageResultsBodyConnectionGroups_2_UserName":
        MessageLookupByLibrary.simpleMessage("@nyan_cat"),
    "pageResultsBodyConnectionGroups_2_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("127 subscribers"),
    "pageResultsBodyLiner": m11,
    "pageResultsBodySearchFilterOptionsVariantDefault":
        MessageLookupByLibrary.simpleMessage("None"),
    "pageResultsBodySearchFilterOptions_1":
        MessageLookupByLibrary.simpleMessage("Location"),
    "pageResultsBodySearchFilterOptions_1_Variant_1":
        MessageLookupByLibrary.simpleMessage("Netherlands"),
    "pageResultsBodySearchFilterOptions_1_Variant_2":
        MessageLookupByLibrary.simpleMessage("Finland"),
    "pageResultsBodySearchFilterOptions_1_Variant_3":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageResultsBodySearchFilterOptions_2":
        MessageLookupByLibrary.simpleMessage("Ping"),
    "pageResultsBodySearchFilterOptions_2_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 100 ms"),
    "pageResultsBodySearchFilterOptions_2_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 500 ms"),
    "pageResultsBodySearchFilterOptions_2_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 2500 ms"),
    "pageResultsBodySearchFilterOptions_3":
        MessageLookupByLibrary.simpleMessage("Uptime"),
    "pageResultsBodySearchFilterOptions_3_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 1 h"),
    "pageResultsBodySearchFilterOptions_3_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 24 h"),
    "pageResultsBodySearchFilterOptions_3_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 96 h"),
    "pageResultsBodySearchFilterOptions_4":
        MessageLookupByLibrary.simpleMessage("Price"),
    "pageResultsBodySearchFilterOptions_4_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 5 ₽"),
    "pageResultsBodySearchFilterOptions_4_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 15 ₽"),
    "pageResultsBodySearchFilterOptions_4_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 25 ₽"),
    "pageResultsBodySearchHint": MessageLookupByLibrary.simpleMessage("Search"),
    "pageResultsFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "Top",
    ),
    "pageResultsFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "Return",
    ),
    "pageSavedAppBar": MessageLookupByLibrary.simpleMessage("Saved"),
    "pageSavedBodyAction": MessageLookupByLibrary.simpleMessage(
      "Bypass & connection settings",
    ),
    "pageSavedBodyConnectionGroups_1_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Netherlands"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14 ms / ~5 h"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("3 ads / 29 ₽"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Finland"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128 ms / ~3 h"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 ad / 15 ₽"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209 ms / 4 min"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Price":
        MessageLookupByLibrary.simpleMessage("free"),
    "pageSavedBodyConnectionGroups_1_UserName":
        MessageLookupByLibrary.simpleMessage("@fenix_go"),
    "pageSavedBodyConnectionGroups_1_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("75 subscribers"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("25 ms / ~2 h"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("2 ads / 25 ₽"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("Germany"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("101 ms / ~3 h"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1 ad / 15 ₽"),
    "pageSavedBodyConnectionGroups_2_UserName":
        MessageLookupByLibrary.simpleMessage("@nyan_cat"),
    "pageSavedBodyConnectionGroups_2_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("127 subscribers"),
    "pageSavedBodyHint": MessageLookupByLibrary.simpleMessage(
      "When using the platform, server connections are saved on the device in local storage. Storage can be exported and imported as a single file. Configurations can also be set up manually by entering target server details.",
    ),
    "pageSavedBodyLiner": m12,
    "pageSavedBodyListActionLeft": MessageLookupByLibrary.simpleMessage(
      "Select",
    ),
    "pageSavedBodyListActionLeftActive": MessageLookupByLibrary.simpleMessage(
      "Cancel",
    ),
    "pageSavedBodyListActionRight": MessageLookupByLibrary.simpleMessage(
      "Delete all",
    ),
    "pageSavedBodyListActionRightActive": m13,
    "pageSavedBodyStats_1_Name": MessageLookupByLibrary.simpleMessage(
      "Working:",
    ),
    "pageSavedBodyStats_1_Value": MessageLookupByLibrary.simpleMessage(
      "32 of 42 (76%)",
    ),
    "pageSavedBodyStats_2_Name": MessageLookupByLibrary.simpleMessage(
      "Online:",
    ),
    "pageSavedBodyStats_2_Value": MessageLookupByLibrary.simpleMessage(
      "21 of 42 (50%)",
    ),
    "pageSavedBodyStats_3_Name": MessageLookupByLibrary.simpleMessage(
      "Last update:",
    ),
    "pageSavedBodyStats_3_Value": MessageLookupByLibrary.simpleMessage(
      "3 d ago",
    ),
    "pageSavedFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "Top",
    ),
    "pageSavedFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "Return",
    ),
    "pageSpamAppBar": MessageLookupByLibrary.simpleMessage("Spam"),
    "pageSpamBodyAction": MessageLookupByLibrary.simpleMessage(
      "Spam feature settings",
    ),
    "pageSpamBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("Participants:"),
    "pageSpamBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("50.3k"),
    "pageSpamBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("Previous wave:"),
    "pageSpamBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("12:00"),
    "pageSpamBodyArsenalGraphBlockStata_3_Name":
        MessageLookupByLibrary.simpleMessage("Next wave:"),
    "pageSpamBodyArsenalGraphBlockStata_3_Value":
        MessageLookupByLibrary.simpleMessage("21:00"),
    "pageSpamBodyArsenalGraphBlockStata_4_Name":
        MessageLookupByLibrary.simpleMessage("Committed spam attacks:"),
    "pageSpamBodyArsenalGraphBlockStata_4_Value":
        MessageLookupByLibrary.simpleMessage("448"),
    "pageSpamBodyArsenalGraphBlockTitle": MessageLookupByLibrary.simpleMessage(
      "Attack activity",
    ),
    "pageSpamBodyHint": MessageLookupByLibrary.simpleMessage(
      "Every device with Linette installed can act as a spammer targeting the emails of internet censors (RKN, Yandex, etc.). This is a way to reach the authorities and push for the lifting of unfair restrictions.",
    ),
    "pageWelcomeBodyBottomChangeLanguage": MessageLookupByLibrary.simpleMessage(
      "Change language",
    ),
    "pageWelcomeBodyBottomGo": MessageLookupByLibrary.simpleMessage(
      "Let\'s go!",
    ),
    "pageWelcomeBodyCenterCarouselFunctionality":
        MessageLookupByLibrary.simpleMessage("💙 Functionality 🩵"),
    "pageWelcomeBodyCenterCarouselMindfulness":
        MessageLookupByLibrary.simpleMessage("💜 Mindfulness 🩷"),
    "pageWelcomeBodyCenterCarouselOpenness":
        MessageLookupByLibrary.simpleMessage("🧡 Openness 💛"),
    "pageWelcomeBodyTopSubtitle": MessageLookupByLibrary.simpleMessage(
      "Plan to save the world",
    ),
    "pageWelcomeBodyTopTitle": MessageLookupByLibrary.simpleMessage(
      " Linette ",
    ),
    "pageWelcomeBodyTopTitleDot": MessageLookupByLibrary.simpleMessage("•"),
    "windowAccountDataActionLeft": MessageLookupByLibrary.simpleMessage(
      "Cancel",
    ),
    "windowAccountDataActionRight": MessageLookupByLibrary.simpleMessage(
      "Done",
    ),
    "windowAccountDataBodyAvaChangerHint": MessageLookupByLibrary.simpleMessage(
      "Change",
    ),
    "windowAccountDataBodyTextFieldHint": MessageLookupByLibrary.simpleMessage(
      "id",
    ),
    "windowAccountDataBodyTextFieldText": MessageLookupByLibrary.simpleMessage(
      "nyan_cat",
    ),
    "windowAccountDataTitle": MessageLookupByLibrary.simpleMessage(
      "Changing data",
    ),
    "windowAccountEnteredAction": MessageLookupByLibrary.simpleMessage("Done"),
    "windowAccountEnteredBodyActionsDeleteAccount":
        MessageLookupByLibrary.simpleMessage("Delete account"),
    "windowAccountEnteredBodyActionsLogOut":
        MessageLookupByLibrary.simpleMessage("Log out"),
    "windowAccountEnteredBodyActionsPublishedConnections":
        MessageLookupByLibrary.simpleMessage("Published connections"),
    "windowAccountEnteredBodyActionsSavedConnections":
        MessageLookupByLibrary.simpleMessage("Saved connections"),
    "windowAccountEnteredBodyUserName": MessageLookupByLibrary.simpleMessage(
      "@nyan_cat",
    ),
    "windowAccountEnteredBodyUserUsersNum": m14,
    "windowAccountEnteredTitle": MessageLookupByLibrary.simpleMessage(
      "Account",
    ),
    "windowAccountNotEnteredAction": MessageLookupByLibrary.simpleMessage(
      "Next",
    ),
    "windowAccountNotEnteredBodyHint_1": MessageLookupByLibrary.simpleMessage(
      "Or",
    ),
    "windowAccountNotEnteredBodyHint_2": MessageLookupByLibrary.simpleMessage(
      "Login via Google",
    ),
    "windowAccountNotEnteredBodyTextFieldHintLogin":
        MessageLookupByLibrary.simpleMessage("Login"),
    "windowAccountNotEnteredBodyTextFieldHintPassword":
        MessageLookupByLibrary.simpleMessage("Password"),
    "windowAccountNotEnteredBodyTitle": MessageLookupByLibrary.simpleMessage(
      "Login / Register",
    ),
    "windowAccountNotEnteredTitle": MessageLookupByLibrary.simpleMessage(
      "Account",
    ),
    "windowArsenalAction": MessageLookupByLibrary.simpleMessage("Done"),
    "windowArsenalBodySectionsBypassAction_1":
        MessageLookupByLibrary.simpleMessage("View and edit saved connections"),
    "windowArsenalBodySectionsBypassAction_2":
        MessageLookupByLibrary.simpleMessage("Import connections"),
    "windowArsenalBodySectionsBypassAction_3":
        MessageLookupByLibrary.simpleMessage("Export connections"),
    "windowArsenalBodySectionsBypassAction_4":
        MessageLookupByLibrary.simpleMessage("Start the system on app launch"),
    "windowArsenalBodySectionsBypassInstruction":
        MessageLookupByLibrary.simpleMessage(
          "When using the platform, server connections are saved locally on your device. This storage can be exported and imported as a single file. You can also set up configurations manually by entering the target server details.\n\nThe bypass feature uses saved connections to circumvent network blocks. If no working configurations remain, you can fetch new ones from the platform.",
        ),
    "windowArsenalBodySectionsBypassTitle":
        MessageLookupByLibrary.simpleMessage("Bypass"),
    "windowArsenalBodySectionsDecentralizationInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Creates a decentralized mesh network in case there is no internet access at all. If you are connected to this network and a remote peer has access to the open internet, you can route your traffic through them, including downloading updates for the app.",
        ),
    "windowArsenalBodySectionsDecentralizationTitle":
        MessageLookupByLibrary.simpleMessage("Decentralization"),
    "windowArsenalBodySectionsExchangeInstruction":
        MessageLookupByLibrary.simpleMessage(
          "The app can connect to a distributed network to share and receive bypass data, updates, and coordination info. This helps during attacks on platform servers or when only a local intranet is available.",
        ),
    "windowArsenalBodySectionsExchangeTitle":
        MessageLookupByLibrary.simpleMessage("Exchange"),
    "windowArsenalBodySectionsPlatformAction_1":
        MessageLookupByLibrary.simpleMessage("Save used connections"),
    "windowArsenalBodySectionsPlatformAction_2":
        MessageLookupByLibrary.simpleMessage("Delete low-quality connections"),
    "windowArsenalBodySectionsPlatformAction_3":
        MessageLookupByLibrary.simpleMessage(
          "Disconnect from the platform under high load",
        ),
    "windowArsenalBodySectionsPlatformInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Providers (developers) publish their own connections on the platform, either for free or for a fee (paid or ad-supported). Once you connect and configure the platform, new connections are saved to your device based on their uptime and the provider\'s rating.",
        ),
    "windowArsenalBodySectionsPlatformTitle":
        MessageLookupByLibrary.simpleMessage("Platform"),
    "windowArsenalBodySectionsSpamAction_1_1":
        MessageLookupByLibrary.simpleMessage("Email type"),
    "windowArsenalBodySectionsSpamAction_1_2_1":
        MessageLookupByLibrary.simpleMessage("Collective"),
    "windowArsenalBodySectionsSpamAction_1_2_2":
        MessageLookupByLibrary.simpleMessage("Personal"),
    "windowArsenalBodySectionsSpamAction_2_1":
        MessageLookupByLibrary.simpleMessage("Email content"),
    "windowArsenalBodySectionsSpamAction_2_2_1":
        MessageLookupByLibrary.simpleMessage("Letter 1"),
    "windowArsenalBodySectionsSpamAction_2_2_2":
        MessageLookupByLibrary.simpleMessage("Letter 2"),
    "windowArsenalBodySectionsSpamAction_3_1":
        MessageLookupByLibrary.simpleMessage("Sending method"),
    "windowArsenalBodySectionsSpamAction_3_2_1":
        MessageLookupByLibrary.simpleMessage("Synchronously"),
    "windowArsenalBodySectionsSpamAction_3_2_2":
        MessageLookupByLibrary.simpleMessage("Randomly"),
    "windowArsenalBodySectionsSpamInstruction":
        MessageLookupByLibrary.simpleMessage(
          "Every device with Linette installed can act as a mail sender targeting internet censors (RKN, Yandex, etc.). Using the platform, exchange, and decentralization mechanisms, devices can coordinate to send emails simultaneously. This helps reach the authorities and push back against unfair restrictions, allowing millions of people to voice their opinions with a higher chance of success.\n\nYou can customize the email body by choosing between a collective template or your own text.",
        ),
    "windowArsenalBodySectionsSpamTitle": MessageLookupByLibrary.simpleMessage(
      "Spam",
    ),
    "windowArsenalBodyTabsBypass": MessageLookupByLibrary.simpleMessage(
      "Bypass",
    ),
    "windowArsenalBodyTabsDecentralization":
        MessageLookupByLibrary.simpleMessage("Decentralization"),
    "windowArsenalBodyTabsExchange": MessageLookupByLibrary.simpleMessage(
      "Exchange",
    ),
    "windowArsenalBodyTabsPlatform": MessageLookupByLibrary.simpleMessage(
      "Platform",
    ),
    "windowArsenalBodyTabsSpam": MessageLookupByLibrary.simpleMessage("Spam"),
    "windowArsenalTitle": MessageLookupByLibrary.simpleMessage(
      "App\'s arsenal",
    ),
    "windowConfirmAccountDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "windowConfirmAccountDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Delete (1/2)"),
    "windowConfirmAccountDeleteBody": MessageLookupByLibrary.simpleMessage(
      "Your account and all data, including your balance, will be permanently deleted. Logins on all devices will be invalid.",
    ),
    "windowConfirmAccountDeleteTitle": MessageLookupByLibrary.simpleMessage(
      "Confirm",
    ),
    "windowConfirmAccountLogOutActionLeft":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "windowConfirmAccountLogOutActionRight":
        MessageLookupByLibrary.simpleMessage("Log out"),
    "windowConfirmAccountLogOutBody": MessageLookupByLibrary.simpleMessage(
      "You will be logged out of your profile. Your login will remain saved on this device.",
    ),
    "windowConfirmAccountLogOutTitle": MessageLookupByLibrary.simpleMessage(
      "Confirm",
    ),
    "windowConfirmPublishedConnectionsDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "windowConfirmPublishedConnectionsDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Delete"),
    "windowConfirmPublishedConnectionsDeleteBody": m15,
    "windowConfirmPublishedConnectionsDeleteTitle":
        MessageLookupByLibrary.simpleMessage("Confirm"),
    "windowConfirmSavedConnectionsDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "windowConfirmSavedConnectionsDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Delete"),
    "windowConfirmSavedConnectionsDeleteBody": m16,
    "windowConfirmSavedConnectionsDeleteTitle":
        MessageLookupByLibrary.simpleMessage("Confirm"),
    "windowEnsureAccountDeleteActionLeft": MessageLookupByLibrary.simpleMessage(
      "Cancel",
    ),
    "windowEnsureAccountDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("Yes, delete"),
    "windowEnsureAccountDeleteBody": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to permanently delete your account?",
    ),
    "windowEnsureAccountDeleteTitle": MessageLookupByLibrary.simpleMessage(
      "Confirm",
    ),
    "windowFeedbackAction": MessageLookupByLibrary.simpleMessage("Ok"),
    "windowFeedbackBody_1": MessageLookupByLibrary.simpleMessage(
      "Service news is published in the ",
    ),
    "windowFeedbackBody_2": MessageLookupByLibrary.simpleMessage(
      "official Telegram channel",
    ),
    "windowFeedbackBody_2_Link": MessageLookupByLibrary.simpleMessage(
      "https://t.me/LinetteTelegramChannel",
    ),
    "windowFeedbackBody_3": MessageLookupByLibrary.simpleMessage("."),
    "windowFeedbackTitle": MessageLookupByLibrary.simpleMessage("Feedback"),
    "windowHintAction": MessageLookupByLibrary.simpleMessage("Ok"),
    "windowHintBody": MessageLookupByLibrary.simpleMessage(
      "If you are facing issues accessing remote resources or want to keep your personal data confidential on an insecure network, one solution might be a reliable VPN connection.\n\nVPN (Virtual Private Network) is an inter-network communication technology for creating secure virtual communication channels. Encrypted traffic data is protected by cryptographic methods so that if an attacker intercepts it, decrypting it would take millions and millions of years.\n\nBesides VPN, there are many other ways to protect yourself online, such as network proxies or changing your IP address. Almost all of them share the working principles of VPN and also have a range of separate communication protocols designed for better performance in specific scenarios (corporate, personal solutions, or other specialized areas).\n\nDespite their broad capabilities, such technologies are based on simple mathematical principles and are not complicated to implement. If you wish, you can deploy your own VPN server or set up a private proxy – this is the best way to maintain control and privacy over your data.\n\nLinette is the same kind of network provider that you could become for yourself if you thoroughly study cybersecurity and the basics of programming.\n\nRemember: no one can physically perceive information, but anyone can bring to life any idea based on that information.",
    ),
    "windowHintTitle": MessageLookupByLibrary.simpleMessage(
      "What is this app for?",
    ),
    "windowLanguageAction": MessageLookupByLibrary.simpleMessage("Done"),
    "windowLanguageBodyChinese": MessageLookupByLibrary.simpleMessage(
      "Chinese",
    ),
    "windowLanguageBodyChineseNative": MessageLookupByLibrary.simpleMessage(
      "中文",
    ),
    "windowLanguageBodyEnglish": MessageLookupByLibrary.simpleMessage(
      "English",
    ),
    "windowLanguageBodyEnglishNative": MessageLookupByLibrary.simpleMessage(
      "English",
    ),
    "windowLanguageBodyRussian": MessageLookupByLibrary.simpleMessage(
      "Russian",
    ),
    "windowLanguageBodyRussianNative": MessageLookupByLibrary.simpleMessage(
      "Русский",
    ),
    "windowLanguageTitle": MessageLookupByLibrary.simpleMessage("App language"),
    "windowNetAction": MessageLookupByLibrary.simpleMessage("Ok"),
    "windowNetBodyParametersBlock_1_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Active connection:"),
    "windowNetBodyParametersBlock_1_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Mobile network:"),
    "windowNetBodyParametersBlock_1_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Telecom operator:"),
    "windowNetBodyParametersBlock_1_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Internet access:"),
    "windowNetBodyParametersBlock_1_Title":
        MessageLookupByLibrary.simpleMessage("Connection status"),
    "windowNetBodyParametersBlock_2_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("SSID:"),
    "windowNetBodyParametersBlock_2_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("BSSID:"),
    "windowNetBodyParametersBlock_2_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("Frequency range:"),
    "windowNetBodyParametersBlock_2_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Network channel number:"),
    "windowNetBodyParametersBlock_2_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("RSSI:"),
    "windowNetBodyParametersBlock_2_Parameter_6_Stata":
        MessageLookupByLibrary.simpleMessage("Connection speed:"),
    "windowNetBodyParametersBlock_2_Title":
        MessageLookupByLibrary.simpleMessage("Wi-Fi network settings"),
    "windowNetBodyParametersBlock_3_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Local IPv4 address:"),
    "windowNetBodyParametersBlock_3_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Local IPv6 address:"),
    "windowNetBodyParametersBlock_3_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("External IP address:"),
    "windowNetBodyParametersBlock_3_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Subnet mask:"),
    "windowNetBodyParametersBlock_3_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("Default gateway:"),
    "windowNetBodyParametersBlock_3_Parameter_6_Stata":
        MessageLookupByLibrary.simpleMessage("Communication interface:"),
    "windowNetBodyParametersBlock_3_Title":
        MessageLookupByLibrary.simpleMessage("IP addressing and routing"),
    "windowNetBodyParametersBlock_4_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("DNS servers:"),
    "windowNetBodyParametersBlock_4_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Private DNS Status:"),
    "windowNetBodyParametersBlock_4_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("DNS Provider:"),
    "windowNetBodyParametersBlock_4_Title":
        MessageLookupByLibrary.simpleMessage("Domain Name System"),
    "windowNetBodyParametersBlock_5_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("VPN connection status:"),
    "windowNetBodyParametersBlock_5_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("VPN interface name:"),
    "windowNetBodyParametersBlock_5_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("System proxy:"),
    "windowNetBodyParametersBlock_5_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("Location:"),
    "windowNetBodyParametersBlock_5_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("IP address type:"),
    "windowNetBodyParametersBlock_5_Title":
        MessageLookupByLibrary.simpleMessage("Bypass and Restriction Control"),
    "windowNetBodyParametersBlock_6_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Ping:"),
    "windowNetBodyParametersBlock_6_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("Packet loss:"),
    "windowNetBodyParametersBlock_6_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("MTU:"),
    "windowNetBodyParametersBlock_6_Title":
        MessageLookupByLibrary.simpleMessage("Network quality metrics"),
    "windowNetConnectionTypeEthernet": MessageLookupByLibrary.simpleMessage(
      "Ethernet",
    ),
    "windowNetConnectionTypeMobile": MessageLookupByLibrary.simpleMessage(
      "Mobile network",
    ),
    "windowNetConnectionTypeNone": MessageLookupByLibrary.simpleMessage("None"),
    "windowNetConnectionTypeOther": MessageLookupByLibrary.simpleMessage(
      "Other",
    ),
    "windowNetConnectionTypeVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "windowNetConnectionTypeWifi": MessageLookupByLibrary.simpleMessage(
      "Wi-Fi",
    ),
    "windowNetDnsProviderAuto": MessageLookupByLibrary.simpleMessage(
      "Automatic",
    ),
    "windowNetInternetAvailable": MessageLookupByLibrary.simpleMessage(
      "Available",
    ),
    "windowNetInternetUnavailable": MessageLookupByLibrary.simpleMessage(
      "Unavailable",
    ),
    "windowNetIpTypeDatacenter": MessageLookupByLibrary.simpleMessage(
      "Data center",
    ),
    "windowNetIpTypeMobile": MessageLookupByLibrary.simpleMessage(
      "Mobile network",
    ),
    "windowNetIpTypeProxy": MessageLookupByLibrary.simpleMessage("Proxy"),
    "windowNetIpTypeRegular": MessageLookupByLibrary.simpleMessage("Regular"),
    "windowNetIpTypeTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "windowNetIpTypeVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "windowNetLocation": m17,
    "windowNetPacketLoss": m18,
    "windowNetPing": m19,
    "windowNetPrivateDnsAuto": MessageLookupByLibrary.simpleMessage(
      "DoT enabled (auto)",
    ),
    "windowNetPrivateDnsOff": MessageLookupByLibrary.simpleMessage("Off"),
    "windowNetPrivateDnsStrict": MessageLookupByLibrary.simpleMessage(
      "DoT enabled (strict)",
    ),
    "windowNetProxyNone": MessageLookupByLibrary.simpleMessage("Not used"),
    "windowNetQualityMeasuring": MessageLookupByLibrary.simpleMessage(
      "Measuring...",
    ),
    "windowNetQualityRefreshAction": MessageLookupByLibrary.simpleMessage(
      "Refresh metrics",
    ),
    "windowNetTelephonyPermissionAction": MessageLookupByLibrary.simpleMessage(
      "Allow mobile network data access",
    ),
    "windowNetTitle": MessageLookupByLibrary.simpleMessage(
      "Network parameters",
    ),
    "windowNetValueUnknown": MessageLookupByLibrary.simpleMessage("—"),
    "windowNetVpnActive": MessageLookupByLibrary.simpleMessage("Active"),
    "windowNetVpnInactive": MessageLookupByLibrary.simpleMessage("Inactive"),
    "windowNetWifiBand": m20,
    "windowNetWifiLinkSpeed": m21,
    "windowNetWifiLocationAction": MessageLookupByLibrary.simpleMessage(
      "Turn on location",
    ),
    "windowNetWifiPermissionAction": MessageLookupByLibrary.simpleMessage(
      "Allow Wi-Fi data access",
    ),
    "windowNetWifiRssi": m22,
    "windowNoConnectionAction": MessageLookupByLibrary.simpleMessage("Ok"),
    "windowNoConnectionBody": MessageLookupByLibrary.simpleMessage(
      "Connect to the internet via mobile data, Wi-Fi, or Ethernet.",
    ),
    "windowNoConnectionBodyOnAutomaticConnection":
        MessageLookupByLibrary.simpleMessage(
          "Autostart failed. Connect to the internet via mobile data, Wi-Fi, or Ethernet.",
        ),
    "windowNoConnectionTitle": MessageLookupByLibrary.simpleMessage(
      "No connection",
    ),
    "windowPublicationActionLeft": MessageLookupByLibrary.simpleMessage(
      "Cancel",
    ),
    "windowPublicationActionRight": MessageLookupByLibrary.simpleMessage(
      "Publish",
    ),
    "windowPublicationBodyAction_1_1": MessageLookupByLibrary.simpleMessage(
      "Import connection",
    ),
    "windowPublicationBodyAction_1_2": MessageLookupByLibrary.simpleMessage(
      "Connection type",
    ),
    "windowPublicationBodyAction_1_2_1": MessageLookupByLibrary.simpleMessage(
      "VPN | OpenVPN",
    ),
    "windowPublicationBodyAction_1_2_2": MessageLookupByLibrary.simpleMessage(
      "VPN | VLESS",
    ),
    "windowPublicationBodyAction_1_3": MessageLookupByLibrary.simpleMessage(
      "Region",
    ),
    "windowPublicationBodyAction_1_3_1": MessageLookupByLibrary.simpleMessage(
      "Netherlands",
    ),
    "windowPublicationBodyAction_1_3_2": MessageLookupByLibrary.simpleMessage(
      "Finland",
    ),
    "windowPublicationBodyAction_1_3_3": MessageLookupByLibrary.simpleMessage(
      "Germany",
    ),
    "windowPublicationBodyAction_2_1": MessageLookupByLibrary.simpleMessage(
      "Ads",
    ),
    "windowPublicationBodyAction_2_1_1": MessageLookupByLibrary.simpleMessage(
      "1 / d",
    ),
    "windowPublicationBodyAction_2_1_2": MessageLookupByLibrary.simpleMessage(
      "2 / d",
    ),
    "windowPublicationBodyAction_2_1_3": MessageLookupByLibrary.simpleMessage(
      "3 / d",
    ),
    "windowPublicationBodyAction_2_2": MessageLookupByLibrary.simpleMessage(
      "Funds",
    ),
    "windowPublicationBodyAction_2_2_1": MessageLookupByLibrary.simpleMessage(
      "10 ₽ / d",
    ),
    "windowPublicationBodyAction_2_2_2": MessageLookupByLibrary.simpleMessage(
      "25 ₽ / d",
    ),
    "windowPublicationBodyAction_2_2_3": MessageLookupByLibrary.simpleMessage(
      "50 ₽ / d",
    ),
    "windowPublicationBodyTextFieldHint": MessageLookupByLibrary.simpleMessage(
      "Key",
    ),
    "windowPublicationBodyTitle_1": MessageLookupByLibrary.simpleMessage(
      "Adding",
    ),
    "windowPublicationBodyTitle_2": MessageLookupByLibrary.simpleMessage(
      "Price",
    ),
    "windowPublicationTitle": MessageLookupByLibrary.simpleMessage(
      "Publication",
    ),
    "windowWalletAction": MessageLookupByLibrary.simpleMessage("Done"),
    "windowWalletBalanceActionAccumulate": MessageLookupByLibrary.simpleMessage(
      "Accumulate ads",
    ),
    "windowWalletBalanceActionTopUp": MessageLookupByLibrary.simpleMessage(
      "Top up",
    ),
    "windowWalletBalanceTableBottomAmount":
        MessageLookupByLibrary.simpleMessage("⏳ ~3 d"),
    "windowWalletBalanceTableBottomDescription":
        MessageLookupByLibrary.simpleMessage("Usage time"),
    "windowWalletBalanceTableTopLeftAmount":
        MessageLookupByLibrary.simpleMessage("💵 150 ₽"),
    "windowWalletBalanceTableTopLeftDescription":
        MessageLookupByLibrary.simpleMessage("Funds"),
    "windowWalletBalanceTableTopRightAmount":
        MessageLookupByLibrary.simpleMessage("📢 3"),
    "windowWalletBalanceTableTopRightDescription":
        MessageLookupByLibrary.simpleMessage("Ads"),
    "windowWalletBalanceTitle": MessageLookupByLibrary.simpleMessage("Balance"),
    "windowWalletIncomeActionWithdraw": MessageLookupByLibrary.simpleMessage(
      "Withdraw",
    ),
    "windowWalletIncomeTableTopLeftAmount":
        MessageLookupByLibrary.simpleMessage("💵 7558 ₽"),
    "windowWalletIncomeTableTopLeftDescription":
        MessageLookupByLibrary.simpleMessage("Accumulated"),
    "windowWalletIncomeTableTopRightAmount":
        MessageLookupByLibrary.simpleMessage("💵 ~109 ₽"),
    "windowWalletIncomeTableTopRightDescription":
        MessageLookupByLibrary.simpleMessage("Per day"),
    "windowWalletIncomeTitle": MessageLookupByLibrary.simpleMessage("Income"),
    "windowWalletTitle": MessageLookupByLibrary.simpleMessage("Wallet"),
  };
}
