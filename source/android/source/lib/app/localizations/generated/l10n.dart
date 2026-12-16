// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Texts {
  Texts();

  static Texts? _current;

  static Texts get current {
    assert(
      _current != null,
      'No instance of Texts was loaded. Try to initialize the Texts delegate before accessing Texts.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Texts> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Texts();
      Texts._current = instance;

      return instance;
    });
  }

  static Texts of(BuildContext context) {
    final instance = Texts.maybeOf(context);
    assert(
      instance != null,
      'No instance of Texts present in the widget tree. Did you add Texts.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static Texts? maybeOf(BuildContext context) {
    return Localizations.of<Texts>(context, Texts);
  }

  /// `Linette`
  String get appTitle {
    return Intl.message('Linette', name: 'appTitle', desc: '', args: []);
  }

  /// ` Linette `
  String get pageWelcomeBodyTopTitle {
    return Intl.message(
      ' Linette ',
      name: 'pageWelcomeBodyTopTitle',
      desc: '',
      args: [],
    );
  }

  /// `•`
  String get pageWelcomeBodyTopTitleDot {
    return Intl.message(
      '•',
      name: 'pageWelcomeBodyTopTitleDot',
      desc: '',
      args: [],
    );
  }

  /// `Plan to save the world`
  String get pageWelcomeBodyTopSubtitle {
    return Intl.message(
      'Plan to save the world',
      name: 'pageWelcomeBodyTopSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `💙 Functionality 🩵`
  String get pageWelcomeBodyCenterCarouselFunctionality {
    return Intl.message(
      '💙 Functionality 🩵',
      name: 'pageWelcomeBodyCenterCarouselFunctionality',
      desc: '',
      args: [],
    );
  }

  /// `🧡 Openness 💛`
  String get pageWelcomeBodyCenterCarouselOpenness {
    return Intl.message(
      '🧡 Openness 💛',
      name: 'pageWelcomeBodyCenterCarouselOpenness',
      desc: '',
      args: [],
    );
  }

  /// `💜 Mindfulness 🩷`
  String get pageWelcomeBodyCenterCarouselMindfulness {
    return Intl.message(
      '💜 Mindfulness 🩷',
      name: 'pageWelcomeBodyCenterCarouselMindfulness',
      desc: '',
      args: [],
    );
  }

  /// `Let's go!`
  String get pageWelcomeBodyBottomGo {
    return Intl.message(
      'Let\'s go!',
      name: 'pageWelcomeBodyBottomGo',
      desc: '',
      args: [],
    );
  }

  /// `Change language`
  String get pageWelcomeBodyBottomChangeLanguage {
    return Intl.message(
      'Change language',
      name: 'pageWelcomeBodyBottomChangeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Linette`
  String get pageHomeAppBar {
    return Intl.message('Linette', name: 'pageHomeAppBar', desc: '', args: []);
  }

  /// `Connection is not secured`
  String get pageHomeBodyTop {
    return Intl.message(
      'Connection is not secured',
      name: 'pageHomeBodyTop',
      desc: '',
      args: [],
    );
  }

  /// `Tap to start the system`
  String get pageHomeBodyCenterTapToConnect {
    return Intl.message(
      'Tap to start the system',
      name: 'pageHomeBodyCenterTapToConnect',
      desc: '',
      args: [],
    );
  }

  /// `Tap to stop the system`
  String get pageHomeBodyCenterTapToDisconnect {
    return Intl.message(
      'Tap to stop the system',
      name: 'pageHomeBodyCenterTapToDisconnect',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands  |  tropic_rain`
  String get pageHomeBodyCenterGoNetherlands {
    return Intl.message(
      'Netherlands  |  tropic_rain',
      name: 'pageHomeBodyCenterGoNetherlands',
      desc: '',
      args: [],
    );
  }

  /// `Finland  |  tropic_rain`
  String get pageHomeBodyCenterGoFinland {
    return Intl.message(
      'Finland  |  tropic_rain',
      name: 'pageHomeBodyCenterGoFinland',
      desc: '',
      args: [],
    );
  }

  /// `Germany  |  tropic_rain`
  String get pageHomeBodyCenterGoGermany {
    return Intl.message(
      'Germany  |  tropic_rain',
      name: 'pageHomeBodyCenterGoGermany',
      desc: '',
      args: [],
    );
  }

  /// `No connection`
  String get pageHomeBodyBottom {
    return Intl.message(
      'No connection',
      name: 'pageHomeBodyBottom',
      desc: '',
      args: [],
    );
  }

  /// `Read more`
  String get pageHomeBodyBottomBar_1 {
    return Intl.message(
      'Read more',
      name: 'pageHomeBodyBottomBar_1',
      desc: '',
      args: [],
    );
  }

  /// ` about the service, built to bypass restrictions.`
  String get pageHomeBodyBottomBar_2 {
    return Intl.message(
      ' about the service, built to bypass restrictions.',
      name: 'pageHomeBodyBottomBar_2',
      desc: '',
      args: [],
    );
  }

  /// `Options`
  String get pageHomeDrawerTop {
    return Intl.message(
      'Options',
      name: 'pageHomeDrawerTop',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get pageHomeDrawerCenterLanguage {
    return Intl.message(
      'Language',
      name: 'pageHomeDrawerCenterLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get pageHomeDrawerCenterFeedback {
    return Intl.message(
      'Feedback',
      name: 'pageHomeDrawerCenterFeedback',
      desc: '',
      args: [],
    );
  }

  /// `Arsenal`
  String get pageHomeDrawerCenterArsenal {
    return Intl.message(
      'Arsenal',
      name: 'pageHomeDrawerCenterArsenal',
      desc: '',
      args: [],
    );
  }

  /// `Network parameters`
  String get pageHomeDrawerCenterNet {
    return Intl.message(
      'Network parameters',
      name: 'pageHomeDrawerCenterNet',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get pageHomeDrawerCenterAccout {
    return Intl.message(
      'Account',
      name: 'pageHomeDrawerCenterAccout',
      desc: '',
      args: [],
    );
  }

  /// `Wallet`
  String get pageHomeDrawerCenterWallet {
    return Intl.message(
      'Wallet',
      name: 'pageHomeDrawerCenterWallet',
      desc: '',
      args: [],
    );
  }

  /// `Start the system on app launch`
  String get pageHomeDrawerBottom {
    return Intl.message(
      'Start the system on app launch',
      name: 'pageHomeDrawerBottom',
      desc: '',
      args: [],
    );
  }

  /// `Control panel`
  String get pageControlAppBar {
    return Intl.message(
      'Control panel',
      name: 'pageControlAppBar',
      desc: '',
      args: [],
    );
  }

  /// `Data Exchange`
  String get pageControlBodyArsenalBlocksExchangeTitle {
    return Intl.message(
      'Data Exchange',
      name: 'pageControlBodyArsenalBlocksExchangeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Participants: `
  String get pageControlBodyArsenalBlocksExchangeStata_1_Name {
    return Intl.message(
      'Participants: ',
      name: 'pageControlBodyArsenalBlocksExchangeStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `371k`
  String get pageControlBodyArsenalBlocksExchangeStata_1_Value {
    return Intl.message(
      '371k',
      name: 'pageControlBodyArsenalBlocksExchangeStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Stability: `
  String get pageControlBodyArsenalBlocksExchangeStata_2_Name {
    return Intl.message(
      'Stability: ',
      name: 'pageControlBodyArsenalBlocksExchangeStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `83%`
  String get pageControlBodyArsenalBlocksExchangeStata_2_Value {
    return Intl.message(
      '83%',
      name: 'pageControlBodyArsenalBlocksExchangeStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pageControlBodyArsenalBlocksExchangeGraph {
    return Intl.message(
      '[chart]',
      name: 'pageControlBodyArsenalBlocksExchangeGraph',
      desc: '',
      args: [],
    );
  }

  /// `Decentralization`
  String get pageControlBodyArsenalBlocksDecentralizationTitle {
    return Intl.message(
      'Decentralization',
      name: 'pageControlBodyArsenalBlocksDecentralizationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Participants: `
  String get pageControlBodyArsenalBlocksDecentralizationStata_1_Name {
    return Intl.message(
      'Participants: ',
      name: 'pageControlBodyArsenalBlocksDecentralizationStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `14k`
  String get pageControlBodyArsenalBlocksDecentralizationStata_1_Value {
    return Intl.message(
      '14k',
      name: 'pageControlBodyArsenalBlocksDecentralizationStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Stability: `
  String get pageControlBodyArsenalBlocksDecentralizationStata_2_Name {
    return Intl.message(
      'Stability: ',
      name: 'pageControlBodyArsenalBlocksDecentralizationStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `71%`
  String get pageControlBodyArsenalBlocksDecentralizationStata_2_Value {
    return Intl.message(
      '71%',
      name: 'pageControlBodyArsenalBlocksDecentralizationStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pageControlBodyArsenalBlocksDecentralizationGraph {
    return Intl.message(
      '[chart]',
      name: 'pageControlBodyArsenalBlocksDecentralizationGraph',
      desc: '',
      args: [],
    );
  }

  /// `RKN Spam`
  String get pageControlBodyArsenalBlocksSpamTitle {
    return Intl.message(
      'RKN Spam',
      name: 'pageControlBodyArsenalBlocksSpamTitle',
      desc: '',
      args: [],
    );
  }

  /// `Participants: `
  String get pageControlBodyArsenalBlocksSpamStata_1_Name {
    return Intl.message(
      'Participants: ',
      name: 'pageControlBodyArsenalBlocksSpamStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `50.3k`
  String get pageControlBodyArsenalBlocksSpamStata_1_Value {
    return Intl.message(
      '50.3k',
      name: 'pageControlBodyArsenalBlocksSpamStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Total attacks: `
  String get pageControlBodyArsenalBlocksSpamStata_2_Name {
    return Intl.message(
      'Total attacks: ',
      name: 'pageControlBodyArsenalBlocksSpamStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `448`
  String get pageControlBodyArsenalBlocksSpamStata_2_Value {
    return Intl.message(
      '448',
      name: 'pageControlBodyArsenalBlocksSpamStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pageControlBodyArsenalBlocksSpamGraph {
    return Intl.message(
      '[chart]',
      name: 'pageControlBodyArsenalBlocksSpamGraph',
      desc: '',
      args: [],
    );
  }

  /// `Saved connections`
  String get pageControlBodyConnectionsBlocksSavedTitle {
    return Intl.message(
      'Saved connections',
      name: 'pageControlBodyConnectionsBlocksSavedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Working: `
  String get pageControlBodyConnectionsBlocksSavedStata_1_Name {
    return Intl.message(
      'Working: ',
      name: 'pageControlBodyConnectionsBlocksSavedStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `74%`
  String get pageControlBodyConnectionsBlocksSavedStata_1_Value {
    return Intl.message(
      '74%',
      name: 'pageControlBodyConnectionsBlocksSavedStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Updated: `
  String get pageControlBodyConnectionsBlocksSavedStata_2_Name {
    return Intl.message(
      'Updated: ',
      name: 'pageControlBodyConnectionsBlocksSavedStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `3d ago`
  String get pageControlBodyConnectionsBlocksSavedStata_2_Value {
    return Intl.message(
      '3d ago',
      name: 'pageControlBodyConnectionsBlocksSavedStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `{num}`
  String pageControlBodyConnectionsBlocksSavedValue(int num) {
    return Intl.message(
      '$num',
      name: 'pageControlBodyConnectionsBlocksSavedValue',
      desc: '',
      args: [num],
    );
  }

  /// `Published connections`
  String get pageControlBodyConnectionsBlocksPublishedTitle {
    return Intl.message(
      'Published connections',
      name: 'pageControlBodyConnectionsBlocksPublishedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Working: `
  String get pageControlBodyConnectionsBlocksPublishedStata_1_Name {
    return Intl.message(
      'Working: ',
      name: 'pageControlBodyConnectionsBlocksPublishedStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `51%`
  String get pageControlBodyConnectionsBlocksPublishedStata_1_Value {
    return Intl.message(
      '51%',
      name: 'pageControlBodyConnectionsBlocksPublishedStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Subscribers: `
  String get pageControlBodyConnectionsBlocksPublishedStata_2_Name {
    return Intl.message(
      'Subscribers: ',
      name: 'pageControlBodyConnectionsBlocksPublishedStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `127`
  String get pageControlBodyConnectionsBlocksPublishedStata_2_Value {
    return Intl.message(
      '127',
      name: 'pageControlBodyConnectionsBlocksPublishedStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `{num}`
  String pageControlBodyConnectionsBlocksPublishedValue(int num) {
    return Intl.message(
      '$num',
      name: 'pageControlBodyConnectionsBlocksPublishedValue',
      desc: '',
      args: [num],
    );
  }

  /// `Search`
  String get pageControlBodySearchHint {
    return Intl.message(
      'Search',
      name: 'pageControlBodySearchHint',
      desc: '',
      args: [],
    );
  }

  /// `None`
  String get pageControlBodySearchFilterOptionsVariantDefault {
    return Intl.message(
      'None',
      name: 'pageControlBodySearchFilterOptionsVariantDefault',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get pageControlBodySearchFilterOptions_1 {
    return Intl.message(
      'Location',
      name: 'pageControlBodySearchFilterOptions_1',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands`
  String get pageControlBodySearchFilterOptions_1_Variant_1 {
    return Intl.message(
      'Netherlands',
      name: 'pageControlBodySearchFilterOptions_1_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `Finland`
  String get pageControlBodySearchFilterOptions_1_Variant_2 {
    return Intl.message(
      'Finland',
      name: 'pageControlBodySearchFilterOptions_1_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageControlBodySearchFilterOptions_1_Variant_3 {
    return Intl.message(
      'Germany',
      name: 'pageControlBodySearchFilterOptions_1_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Ping`
  String get pageControlBodySearchFilterOptions_2 {
    return Intl.message(
      'Ping',
      name: 'pageControlBodySearchFilterOptions_2',
      desc: '',
      args: [],
    );
  }

  /// `< 100ms`
  String get pageControlBodySearchFilterOptions_2_Variant_1 {
    return Intl.message(
      '< 100ms',
      name: 'pageControlBodySearchFilterOptions_2_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `< 500ms`
  String get pageControlBodySearchFilterOptions_2_Variant_2 {
    return Intl.message(
      '< 500ms',
      name: 'pageControlBodySearchFilterOptions_2_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `< 2500ms`
  String get pageControlBodySearchFilterOptions_2_Variant_3 {
    return Intl.message(
      '< 2500ms',
      name: 'pageControlBodySearchFilterOptions_2_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Uptime`
  String get pageControlBodySearchFilterOptions_3 {
    return Intl.message(
      'Uptime',
      name: 'pageControlBodySearchFilterOptions_3',
      desc: '',
      args: [],
    );
  }

  /// `< 1h`
  String get pageControlBodySearchFilterOptions_3_Variant_1 {
    return Intl.message(
      '< 1h',
      name: 'pageControlBodySearchFilterOptions_3_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `< 24h`
  String get pageControlBodySearchFilterOptions_3_Variant_2 {
    return Intl.message(
      '< 24h',
      name: 'pageControlBodySearchFilterOptions_3_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `< 96h`
  String get pageControlBodySearchFilterOptions_3_Variant_3 {
    return Intl.message(
      '< 96h',
      name: 'pageControlBodySearchFilterOptions_3_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get pageControlBodySearchFilterOptions_4 {
    return Intl.message(
      'Price',
      name: 'pageControlBodySearchFilterOptions_4',
      desc: '',
      args: [],
    );
  }

  /// `< 5₽`
  String get pageControlBodySearchFilterOptions_4_Variant_1 {
    return Intl.message(
      '< 5₽',
      name: 'pageControlBodySearchFilterOptions_4_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `< 15₽`
  String get pageControlBodySearchFilterOptions_4_Variant_2 {
    return Intl.message(
      '< 15₽',
      name: 'pageControlBodySearchFilterOptions_4_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `< 25₽`
  String get pageControlBodySearchFilterOptions_4_Variant_3 {
    return Intl.message(
      '< 25₽',
      name: 'pageControlBodySearchFilterOptions_4_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Top by quality`
  String get pageControlBodySortingTipsTips_1 {
    return Intl.message(
      'Top by quality',
      name: 'pageControlBodySortingTipsTips_1',
      desc: '',
      args: [],
    );
  }

  /// `Top by price`
  String get pageControlBodySortingTipsTips_2 {
    return Intl.message(
      'Top by price',
      name: 'pageControlBodySortingTipsTips_2',
      desc: '',
      args: [],
    );
  }

  /// `Top by balance`
  String get pageControlBodySortingTipsTips_3 {
    return Intl.message(
      'Top by balance',
      name: 'pageControlBodySortingTipsTips_3',
      desc: '',
      args: [],
    );
  }

  /// `Platform feature is disabled.\nChange`
  String get pageControlBodySortingTipsAction {
    return Intl.message(
      'Platform feature is disabled.\nChange',
      name: 'pageControlBodySortingTipsAction',
      desc: '',
      args: [],
    );
  }

  /// `Publish`
  String get pageControlFloatingActionButton {
    return Intl.message(
      'Publish',
      name: 'pageControlFloatingActionButton',
      desc: '',
      args: [],
    );
  }

  /// `Results`
  String get pageResultsAppBar {
    return Intl.message(
      'Results',
      name: 'pageResultsAppBar',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get pageResultsBodySearchHint {
    return Intl.message(
      'Search',
      name: 'pageResultsBodySearchHint',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands tropic_rain`
  String get pageResultsBodySearchText {
    return Intl.message(
      'Netherlands tropic_rain',
      name: 'pageResultsBodySearchText',
      desc: '',
      args: [],
    );
  }

  /// `None`
  String get pageResultsBodySearchFilterOptionsVariantDefault {
    return Intl.message(
      'None',
      name: 'pageResultsBodySearchFilterOptionsVariantDefault',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get pageResultsBodySearchFilterOptions_1 {
    return Intl.message(
      'Location',
      name: 'pageResultsBodySearchFilterOptions_1',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands`
  String get pageResultsBodySearchFilterOptions_1_Variant_1 {
    return Intl.message(
      'Netherlands',
      name: 'pageResultsBodySearchFilterOptions_1_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `Finland`
  String get pageResultsBodySearchFilterOptions_1_Variant_2 {
    return Intl.message(
      'Finland',
      name: 'pageResultsBodySearchFilterOptions_1_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageResultsBodySearchFilterOptions_1_Variant_3 {
    return Intl.message(
      'Germany',
      name: 'pageResultsBodySearchFilterOptions_1_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Ping`
  String get pageResultsBodySearchFilterOptions_2 {
    return Intl.message(
      'Ping',
      name: 'pageResultsBodySearchFilterOptions_2',
      desc: '',
      args: [],
    );
  }

  /// `< 100ms`
  String get pageResultsBodySearchFilterOptions_2_Variant_1 {
    return Intl.message(
      '< 100ms',
      name: 'pageResultsBodySearchFilterOptions_2_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `< 500ms`
  String get pageResultsBodySearchFilterOptions_2_Variant_2 {
    return Intl.message(
      '< 500ms',
      name: 'pageResultsBodySearchFilterOptions_2_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `< 2500ms`
  String get pageResultsBodySearchFilterOptions_2_Variant_3 {
    return Intl.message(
      '< 2500ms',
      name: 'pageResultsBodySearchFilterOptions_2_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Uptime`
  String get pageResultsBodySearchFilterOptions_3 {
    return Intl.message(
      'Uptime',
      name: 'pageResultsBodySearchFilterOptions_3',
      desc: '',
      args: [],
    );
  }

  /// `< 1h`
  String get pageResultsBodySearchFilterOptions_3_Variant_1 {
    return Intl.message(
      '< 1h',
      name: 'pageResultsBodySearchFilterOptions_3_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `< 24h`
  String get pageResultsBodySearchFilterOptions_3_Variant_2 {
    return Intl.message(
      '< 24h',
      name: 'pageResultsBodySearchFilterOptions_3_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `< 96h`
  String get pageResultsBodySearchFilterOptions_3_Variant_3 {
    return Intl.message(
      '< 96h',
      name: 'pageResultsBodySearchFilterOptions_3_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get pageResultsBodySearchFilterOptions_4 {
    return Intl.message(
      'Price',
      name: 'pageResultsBodySearchFilterOptions_4',
      desc: '',
      args: [],
    );
  }

  /// `< 5₽`
  String get pageResultsBodySearchFilterOptions_4_Variant_1 {
    return Intl.message(
      '< 5₽',
      name: 'pageResultsBodySearchFilterOptions_4_Variant_1',
      desc: '',
      args: [],
    );
  }

  /// `< 15₽`
  String get pageResultsBodySearchFilterOptions_4_Variant_2 {
    return Intl.message(
      '< 15₽',
      name: 'pageResultsBodySearchFilterOptions_4_Variant_2',
      desc: '',
      args: [],
    );
  }

  /// `< 25₽`
  String get pageResultsBodySearchFilterOptions_4_Variant_3 {
    return Intl.message(
      '< 25₽',
      name: 'pageResultsBodySearchFilterOptions_4_Variant_3',
      desc: '',
      args: [],
    );
  }

  /// `{num, plural, one{{num} server online} other{{num} servers online}}`
  String pageResultsBodyLiner(int num) {
    return Intl.plural(
      num,
      one: '$num server online',
      other: '$num servers online',
      name: 'pageResultsBodyLiner',
      desc: '',
      args: [num],
    );
  }

  /// `More ({num})`
  String pageResultsBodyConnectionGroupsAction(int num) {
    return Intl.message(
      'More ($num)',
      name: 'pageResultsBodyConnectionGroupsAction',
      desc: '',
      args: [num],
    );
  }

  /// `@fenix_go`
  String get pageResultsBodyConnectionGroups_1_UserName {
    return Intl.message(
      '@fenix_go',
      name: 'pageResultsBodyConnectionGroups_1_UserName',
      desc: '',
      args: [],
    );
  }

  /// `75 subscribers`
  String get pageResultsBodyConnectionGroups_1_UserSubscribers {
    return Intl.message(
      '75 subscribers',
      name: 'pageResultsBodyConnectionGroups_1_UserSubscribers',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands`
  String get pageResultsBodyConnectionGroups_1_Connection_1_Country {
    return Intl.message(
      'Netherlands',
      name: 'pageResultsBodyConnectionGroups_1_Connection_1_Country',
      desc: '',
      args: [],
    );
  }

  /// `14ms / ~5h`
  String get pageResultsBodyConnectionGroups_1_Connection_1_Parameters {
    return Intl.message(
      '14ms / ~5h',
      name: 'pageResultsBodyConnectionGroups_1_Connection_1_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `3 ads / 29₽`
  String get pageResultsBodyConnectionGroups_1_Connection_1_Price {
    return Intl.message(
      '3 ads / 29₽',
      name: 'pageResultsBodyConnectionGroups_1_Connection_1_Price',
      desc: '',
      args: [],
    );
  }

  /// `Finland`
  String get pageResultsBodyConnectionGroups_1_Connection_2_Country {
    return Intl.message(
      'Finland',
      name: 'pageResultsBodyConnectionGroups_1_Connection_2_Country',
      desc: '',
      args: [],
    );
  }

  /// `128ms / ~3h`
  String get pageResultsBodyConnectionGroups_1_Connection_2_Parameters {
    return Intl.message(
      '128ms / ~3h',
      name: 'pageResultsBodyConnectionGroups_1_Connection_2_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `1 ad / 15 ₽`
  String get pageResultsBodyConnectionGroups_1_Connection_2_Price {
    return Intl.message(
      '1 ad / 15 ₽',
      name: 'pageResultsBodyConnectionGroups_1_Connection_2_Price',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageResultsBodyConnectionGroups_1_Connection_3_Country {
    return Intl.message(
      'Germany',
      name: 'pageResultsBodyConnectionGroups_1_Connection_3_Country',
      desc: '',
      args: [],
    );
  }

  /// `209ms / 4min`
  String get pageResultsBodyConnectionGroups_1_Connection_3_Parameters {
    return Intl.message(
      '209ms / 4min',
      name: 'pageResultsBodyConnectionGroups_1_Connection_3_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `free`
  String get pageResultsBodyConnectionGroups_1_Connection_3_Price {
    return Intl.message(
      'free',
      name: 'pageResultsBodyConnectionGroups_1_Connection_3_Price',
      desc: '',
      args: [],
    );
  }

  /// `@nyan_cat`
  String get pageResultsBodyConnectionGroups_2_UserName {
    return Intl.message(
      '@nyan_cat',
      name: 'pageResultsBodyConnectionGroups_2_UserName',
      desc: '',
      args: [],
    );
  }

  /// `127 subscribers`
  String get pageResultsBodyConnectionGroups_2_UserSubscribers {
    return Intl.message(
      '127 subscribers',
      name: 'pageResultsBodyConnectionGroups_2_UserSubscribers',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageResultsBodyConnectionGroups_2_Connection_1_Country {
    return Intl.message(
      'Germany',
      name: 'pageResultsBodyConnectionGroups_2_Connection_1_Country',
      desc: '',
      args: [],
    );
  }

  /// `25ms / ~2h`
  String get pageResultsBodyConnectionGroups_2_Connection_1_Parameters {
    return Intl.message(
      '25ms / ~2h',
      name: 'pageResultsBodyConnectionGroups_2_Connection_1_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `2 ads / 25₽`
  String get pageResultsBodyConnectionGroups_2_Connection_1_Price {
    return Intl.message(
      '2 ads / 25₽',
      name: 'pageResultsBodyConnectionGroups_2_Connection_1_Price',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageResultsBodyConnectionGroups_2_Connection_2_Country {
    return Intl.message(
      'Germany',
      name: 'pageResultsBodyConnectionGroups_2_Connection_2_Country',
      desc: '',
      args: [],
    );
  }

  /// `101ms / ~3h`
  String get pageResultsBodyConnectionGroups_2_Connection_2_Parameters {
    return Intl.message(
      '101ms / ~3h',
      name: 'pageResultsBodyConnectionGroups_2_Connection_2_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `1 ad / 15 ₽`
  String get pageResultsBodyConnectionGroups_2_Connection_2_Price {
    return Intl.message(
      '1 ad / 15 ₽',
      name: 'pageResultsBodyConnectionGroups_2_Connection_2_Price',
      desc: '',
      args: [],
    );
  }

  /// `Top`
  String get pageResultsFloatingActionButton_1 {
    return Intl.message(
      'Top',
      name: 'pageResultsFloatingActionButton_1',
      desc: '',
      args: [],
    );
  }

  /// `Return`
  String get pageResultsFloatingActionButton_2 {
    return Intl.message(
      'Return',
      name: 'pageResultsFloatingActionButton_2',
      desc: '',
      args: [],
    );
  }

  /// `Saved`
  String get pageSavedAppBar {
    return Intl.message('Saved', name: 'pageSavedAppBar', desc: '', args: []);
  }

  /// `When using the platform, server connections are saved on the device in local storage. Storage can be exported and imported as a single file. Configurations can also be set up manually by entering target server details.`
  String get pageSavedBodyHint {
    return Intl.message(
      'When using the platform, server connections are saved on the device in local storage. Storage can be exported and imported as a single file. Configurations can also be set up manually by entering target server details.',
      name: 'pageSavedBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Working:  `
  String get pageSavedBodyStats_1_Name {
    return Intl.message(
      'Working:  ',
      name: 'pageSavedBodyStats_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `32 of 42 (74%)`
  String get pageSavedBodyStats_1_Value {
    return Intl.message(
      '32 of 42 (74%)',
      name: 'pageSavedBodyStats_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Online:  `
  String get pageSavedBodyStats_2_Name {
    return Intl.message(
      'Online:  ',
      name: 'pageSavedBodyStats_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `21 of 42 (51%)`
  String get pageSavedBodyStats_2_Value {
    return Intl.message(
      '21 of 42 (51%)',
      name: 'pageSavedBodyStats_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `Last updated:  `
  String get pageSavedBodyStats_3_Name {
    return Intl.message(
      'Last updated:  ',
      name: 'pageSavedBodyStats_3_Name',
      desc: '',
      args: [],
    );
  }

  /// `3d ago`
  String get pageSavedBodyStats_3_Value {
    return Intl.message(
      '3d ago',
      name: 'pageSavedBodyStats_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Bypass & connection settings`
  String get pageSavedBodyAction {
    return Intl.message(
      'Bypass & connection settings',
      name: 'pageSavedBodyAction',
      desc: '',
      args: [],
    );
  }

  /// `{num, plural, one{{num} server} other{{num} servers}}`
  String pageSavedBodyLiner(int num) {
    return Intl.plural(
      num,
      one: '$num server',
      other: '$num servers',
      name: 'pageSavedBodyLiner',
      desc: '',
      args: [num],
    );
  }

  /// `Select`
  String get pageSavedBodyListActionLeft {
    return Intl.message(
      'Select',
      name: 'pageSavedBodyListActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get pageSavedBodyListActionLeftActive {
    return Intl.message(
      'Cancel',
      name: 'pageSavedBodyListActionLeftActive',
      desc: '',
      args: [],
    );
  }

  /// `Delete all`
  String get pageSavedBodyListActionRight {
    return Intl.message(
      'Delete all',
      name: 'pageSavedBodyListActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Delete ({num})`
  String pageSavedBodyListActionRightActive(int num) {
    return Intl.message(
      'Delete ($num)',
      name: 'pageSavedBodyListActionRightActive',
      desc: '',
      args: [num],
    );
  }

  /// `@fenix_go`
  String get pageSavedBodyConnectionGroups_1_UserName {
    return Intl.message(
      '@fenix_go',
      name: 'pageSavedBodyConnectionGroups_1_UserName',
      desc: '',
      args: [],
    );
  }

  /// `75 subscribers`
  String get pageSavedBodyConnectionGroups_1_UserSubscribers {
    return Intl.message(
      '75 subscribers',
      name: 'pageSavedBodyConnectionGroups_1_UserSubscribers',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands`
  String get pageSavedBodyConnectionGroups_1_Connection_1_Country {
    return Intl.message(
      'Netherlands',
      name: 'pageSavedBodyConnectionGroups_1_Connection_1_Country',
      desc: '',
      args: [],
    );
  }

  /// `14ms / ~5h`
  String get pageSavedBodyConnectionGroups_1_Connection_1_Parameters {
    return Intl.message(
      '14ms / ~5h',
      name: 'pageSavedBodyConnectionGroups_1_Connection_1_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `3 ads / 29₽`
  String get pageSavedBodyConnectionGroups_1_Connection_1_Price {
    return Intl.message(
      '3 ads / 29₽',
      name: 'pageSavedBodyConnectionGroups_1_Connection_1_Price',
      desc: '',
      args: [],
    );
  }

  /// `Finland`
  String get pageSavedBodyConnectionGroups_1_Connection_2_Country {
    return Intl.message(
      'Finland',
      name: 'pageSavedBodyConnectionGroups_1_Connection_2_Country',
      desc: '',
      args: [],
    );
  }

  /// `128ms / ~3h`
  String get pageSavedBodyConnectionGroups_1_Connection_2_Parameters {
    return Intl.message(
      '128ms / ~3h',
      name: 'pageSavedBodyConnectionGroups_1_Connection_2_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `1 ad / 15 ₽`
  String get pageSavedBodyConnectionGroups_1_Connection_2_Price {
    return Intl.message(
      '1 ad / 15 ₽',
      name: 'pageSavedBodyConnectionGroups_1_Connection_2_Price',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageSavedBodyConnectionGroups_1_Connection_3_Country {
    return Intl.message(
      'Germany',
      name: 'pageSavedBodyConnectionGroups_1_Connection_3_Country',
      desc: '',
      args: [],
    );
  }

  /// `209ms / 4min`
  String get pageSavedBodyConnectionGroups_1_Connection_3_Parameters {
    return Intl.message(
      '209ms / 4min',
      name: 'pageSavedBodyConnectionGroups_1_Connection_3_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `free`
  String get pageSavedBodyConnectionGroups_1_Connection_3_Price {
    return Intl.message(
      'free',
      name: 'pageSavedBodyConnectionGroups_1_Connection_3_Price',
      desc: '',
      args: [],
    );
  }

  /// `@nyan_cat`
  String get pageSavedBodyConnectionGroups_2_UserName {
    return Intl.message(
      '@nyan_cat',
      name: 'pageSavedBodyConnectionGroups_2_UserName',
      desc: '',
      args: [],
    );
  }

  /// `127 subscribers`
  String get pageSavedBodyConnectionGroups_2_UserSubscribers {
    return Intl.message(
      '127 subscribers',
      name: 'pageSavedBodyConnectionGroups_2_UserSubscribers',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageSavedBodyConnectionGroups_2_Connection_1_Country {
    return Intl.message(
      'Germany',
      name: 'pageSavedBodyConnectionGroups_2_Connection_1_Country',
      desc: '',
      args: [],
    );
  }

  /// `25ms / ~2h`
  String get pageSavedBodyConnectionGroups_2_Connection_1_Parameters {
    return Intl.message(
      '25ms / ~2h',
      name: 'pageSavedBodyConnectionGroups_2_Connection_1_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `2 ads / 25₽`
  String get pageSavedBodyConnectionGroups_2_Connection_1_Price {
    return Intl.message(
      '2 ads / 25₽',
      name: 'pageSavedBodyConnectionGroups_2_Connection_1_Price',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pageSavedBodyConnectionGroups_2_Connection_2_Country {
    return Intl.message(
      'Germany',
      name: 'pageSavedBodyConnectionGroups_2_Connection_2_Country',
      desc: '',
      args: [],
    );
  }

  /// `101ms / ~3h`
  String get pageSavedBodyConnectionGroups_2_Connection_2_Parameters {
    return Intl.message(
      '101ms / ~3h',
      name: 'pageSavedBodyConnectionGroups_2_Connection_2_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `1 ad / 15 ₽`
  String get pageSavedBodyConnectionGroups_2_Connection_2_Price {
    return Intl.message(
      '1 ad / 15 ₽',
      name: 'pageSavedBodyConnectionGroups_2_Connection_2_Price',
      desc: '',
      args: [],
    );
  }

  /// `Top`
  String get pageSavedFloatingActionButton_1 {
    return Intl.message(
      'Top',
      name: 'pageSavedFloatingActionButton_1',
      desc: '',
      args: [],
    );
  }

  /// `Return`
  String get pageSavedFloatingActionButton_2 {
    return Intl.message(
      'Return',
      name: 'pageSavedFloatingActionButton_2',
      desc: '',
      args: [],
    );
  }

  /// `Published`
  String get pagePublishedAppBar {
    return Intl.message(
      'Published',
      name: 'pagePublishedAppBar',
      desc: '',
      args: [],
    );
  }

  /// `Usage activity`
  String get pagePublishedBodyConnectionsGraphBlockTitle {
    return Intl.message(
      'Usage activity',
      name: 'pagePublishedBodyConnectionsGraphBlockTitle',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pagePublishedBodyConnectionsGraphBlockTitleGraph {
    return Intl.message(
      '[chart]',
      name: 'pagePublishedBodyConnectionsGraphBlockTitleGraph',
      desc: '',
      args: [],
    );
  }

  /// `Published connections become available to all platform users. Their usage is affected by regional availability, price, and connection stability.`
  String get pagePublishedBodyHint {
    return Intl.message(
      'Published connections become available to all platform users. Their usage is affected by regional availability, price, and connection stability.',
      name: 'pagePublishedBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Working:  `
  String get pagePublishedBodyStats_1_Name {
    return Intl.message(
      'Working:  ',
      name: 'pagePublishedBodyStats_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `8 of 17 (51%)`
  String get pagePublishedBodyStats_1_Value {
    return Intl.message(
      '8 of 17 (51%)',
      name: 'pagePublishedBodyStats_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Online:  `
  String get pagePublishedBodyStats_2_Name {
    return Intl.message(
      'Online:  ',
      name: 'pagePublishedBodyStats_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `15 of 17 (95%)`
  String get pagePublishedBodyStats_2_Value {
    return Intl.message(
      '15 of 17 (95%)',
      name: 'pagePublishedBodyStats_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `Regional availability:  `
  String get pagePublishedBodyStats_3_Name {
    return Intl.message(
      'Regional availability:  ',
      name: 'pagePublishedBodyStats_3_Name',
      desc: '',
      args: [],
    );
  }

  /// `191 of 298 (81%)`
  String get pagePublishedBodyStats_3_Value {
    return Intl.message(
      '191 of 298 (81%)',
      name: 'pagePublishedBodyStats_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Subscribers:  `
  String get pagePublishedBodyStats_4_Name {
    return Intl.message(
      'Subscribers:  ',
      name: 'pagePublishedBodyStats_4_Name',
      desc: '',
      args: [],
    );
  }

  /// `127`
  String get pagePublishedBodyStats_4_Value {
    return Intl.message(
      '127',
      name: 'pagePublishedBodyStats_4_Value',
      desc: '',
      args: [],
    );
  }

  /// `Last update:  `
  String get pagePublishedBodyStats_5_Name {
    return Intl.message(
      'Last update:  ',
      name: 'pagePublishedBodyStats_5_Name',
      desc: '',
      args: [],
    );
  }

  /// `3d ago`
  String get pagePublishedBodyStats_5_Value {
    return Intl.message(
      '3d ago',
      name: 'pagePublishedBodyStats_5_Value',
      desc: '',
      args: [],
    );
  }

  /// `Publication revenue`
  String get pagePublishedBodyAction {
    return Intl.message(
      'Publication revenue',
      name: 'pagePublishedBodyAction',
      desc: '',
      args: [],
    );
  }

  /// `{num, plural, one{{num} server} other{{num} servers}}`
  String pagePublishedBodyLiner(int num) {
    return Intl.plural(
      num,
      one: '$num server',
      other: '$num servers',
      name: 'pagePublishedBodyLiner',
      desc: '',
      args: [num],
    );
  }

  /// `Select`
  String get pagePublishedBodyListActionLeft {
    return Intl.message(
      'Select',
      name: 'pagePublishedBodyListActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get pagePublishedBodyListActionLeftActive {
    return Intl.message(
      'Cancel',
      name: 'pagePublishedBodyListActionLeftActive',
      desc: '',
      args: [],
    );
  }

  /// `Delete all`
  String get pagePublishedBodyListActionRight {
    return Intl.message(
      'Delete all',
      name: 'pagePublishedBodyListActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Delete ({num})`
  String pagePublishedBodyListActionRightActive(int num) {
    return Intl.message(
      'Delete ($num)',
      name: 'pagePublishedBodyListActionRightActive',
      desc: '',
      args: [num],
    );
  }

  /// `Netherlands`
  String get pagePublishedBodyConnectionsGroupOwnConnection_1_Country {
    return Intl.message(
      'Netherlands',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_1_Country',
      desc: '',
      args: [],
    );
  }

  /// `14ms / ~5h`
  String get pagePublishedBodyConnectionsGroupOwnConnection_1_Parameters {
    return Intl.message(
      '14ms / ~5h',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_1_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `3 ads / 29₽`
  String get pagePublishedBodyConnectionsGroupOwnConnection_1_Price {
    return Intl.message(
      '3 ads / 29₽',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_1_Price',
      desc: '',
      args: [],
    );
  }

  /// `Finland`
  String get pagePublishedBodyConnectionsGroupOwnConnection_2_Country {
    return Intl.message(
      'Finland',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_2_Country',
      desc: '',
      args: [],
    );
  }

  /// `128ms / ~3h`
  String get pagePublishedBodyConnectionsGroupOwnConnection_2_Parameters {
    return Intl.message(
      '128ms / ~3h',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_2_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `1 ad / 15 ₽`
  String get pagePublishedBodyConnectionsGroupOwnConnection_2_Price {
    return Intl.message(
      '1 ad / 15 ₽',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_2_Price',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get pagePublishedBodyConnectionsGroupOwnConnection_3_Country {
    return Intl.message(
      'Germany',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_3_Country',
      desc: '',
      args: [],
    );
  }

  /// `209ms / 4min`
  String get pagePublishedBodyConnectionsGroupOwnConnection_3_Parameters {
    return Intl.message(
      '209ms / 4min',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_3_Parameters',
      desc: '',
      args: [],
    );
  }

  /// `free`
  String get pagePublishedBodyConnectionsGroupOwnConnection_3_Price {
    return Intl.message(
      'free',
      name: 'pagePublishedBodyConnectionsGroupOwnConnection_3_Price',
      desc: '',
      args: [],
    );
  }

  /// `Top`
  String get pagePublishedFloatingActionButton_1 {
    return Intl.message(
      'Top',
      name: 'pagePublishedFloatingActionButton_1',
      desc: '',
      args: [],
    );
  }

  /// `Return`
  String get pagePublishedFloatingActionButton_2 {
    return Intl.message(
      'Return',
      name: 'pagePublishedFloatingActionButton_2',
      desc: '',
      args: [],
    );
  }

  /// `Exchange`
  String get pageExchangeAppBar {
    return Intl.message(
      'Exchange',
      name: 'pageExchangeAppBar',
      desc: '',
      args: [],
    );
  }

  /// `Peer activity`
  String get pageExchangeBodyArsenalGraphBlockTitle {
    return Intl.message(
      'Peer activity',
      name: 'pageExchangeBodyArsenalGraphBlockTitle',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pageExchangeBodyArsenalGraphBlockGraph {
    return Intl.message(
      '[chart]',
      name: 'pageExchangeBodyArsenalGraphBlockGraph',
      desc: '',
      args: [],
    );
  }

  /// `Participants:  `
  String get pageExchangeBodyArsenalGraphBlockStata_1_Name {
    return Intl.message(
      'Participants:  ',
      name: 'pageExchangeBodyArsenalGraphBlockStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `371k`
  String get pageExchangeBodyArsenalGraphBlockStata_1_Value {
    return Intl.message(
      '371k',
      name: 'pageExchangeBodyArsenalGraphBlockStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Peer stability:  `
  String get pageExchangeBodyArsenalGraphBlockStata_2_Name {
    return Intl.message(
      'Peer stability:  ',
      name: 'pageExchangeBodyArsenalGraphBlockStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `83%`
  String get pageExchangeBodyArsenalGraphBlockStata_2_Value {
    return Intl.message(
      '83%',
      name: 'pageExchangeBodyArsenalGraphBlockStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `The app can connect to a distributed network to share and receive data for circumvention, updates, and coordination. This helps during attacks on platform servers or when only an intraregional network is available.`
  String get pageExchangeBodyHint {
    return Intl.message(
      'The app can connect to a distributed network to share and receive data for circumvention, updates, and coordination. This helps during attacks on platform servers or when only an intraregional network is available.',
      name: 'pageExchangeBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Exchange feature settings`
  String get pageExchangeBodyAction {
    return Intl.message(
      'Exchange feature settings',
      name: 'pageExchangeBodyAction',
      desc: '',
      args: [],
    );
  }

  /// `Decentralization`
  String get pageDecentralizationAppBar {
    return Intl.message(
      'Decentralization',
      name: 'pageDecentralizationAppBar',
      desc: '',
      args: [],
    );
  }

  /// `Network activity`
  String get pageDecentralizationBodyArsenalGraphBlockTitle {
    return Intl.message(
      'Network activity',
      name: 'pageDecentralizationBodyArsenalGraphBlockTitle',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pageDecentralizationBodyArsenalGraphBlockGraph {
    return Intl.message(
      '[chart]',
      name: 'pageDecentralizationBodyArsenalGraphBlockGraph',
      desc: '',
      args: [],
    );
  }

  /// `Participants:  `
  String get pageDecentralizationBodyArsenalGraphBlockStata_1_Name {
    return Intl.message(
      'Participants:  ',
      name: 'pageDecentralizationBodyArsenalGraphBlockStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `14k`
  String get pageDecentralizationBodyArsenalGraphBlockStata_1_Value {
    return Intl.message(
      '14k',
      name: 'pageDecentralizationBodyArsenalGraphBlockStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Network stability:  `
  String get pageDecentralizationBodyArsenalGraphBlockStata_2_Name {
    return Intl.message(
      'Network stability:  ',
      name: 'pageDecentralizationBodyArsenalGraphBlockStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `71%`
  String get pageDecentralizationBodyArsenalGraphBlockStata_2_Value {
    return Intl.message(
      '71%',
      name: 'pageDecentralizationBodyArsenalGraphBlockStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `Creating a decentralized internet network in case there is no internet access at all. If you are connected to the decentralized network and one of its remote members has access to the open internet, you can reach it through that intermediary, including updating app data.`
  String get pageDecentralizationBodyHint {
    return Intl.message(
      'Creating a decentralized internet network in case there is no internet access at all. If you are connected to the decentralized network and one of its remote members has access to the open internet, you can reach it through that intermediary, including updating app data.',
      name: 'pageDecentralizationBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Decentralization feature settings`
  String get pageDecentralizationBodyAction {
    return Intl.message(
      'Decentralization feature settings',
      name: 'pageDecentralizationBodyAction',
      desc: '',
      args: [],
    );
  }

  /// `Spam`
  String get pageSpamAppBar {
    return Intl.message('Spam', name: 'pageSpamAppBar', desc: '', args: []);
  }

  /// `Attack activity`
  String get pageSpamBodyArsenalGraphBlockTitle {
    return Intl.message(
      'Attack activity',
      name: 'pageSpamBodyArsenalGraphBlockTitle',
      desc: '',
      args: [],
    );
  }

  /// `[chart]`
  String get pageSpamBodyArsenalGraphBlockGraph {
    return Intl.message(
      '[chart]',
      name: 'pageSpamBodyArsenalGraphBlockGraph',
      desc: '',
      args: [],
    );
  }

  /// `Participants:  `
  String get pageSpamBodyArsenalGraphBlockStata_1_Name {
    return Intl.message(
      'Participants:  ',
      name: 'pageSpamBodyArsenalGraphBlockStata_1_Name',
      desc: '',
      args: [],
    );
  }

  /// `50.3k`
  String get pageSpamBodyArsenalGraphBlockStata_1_Value {
    return Intl.message(
      '50.3k',
      name: 'pageSpamBodyArsenalGraphBlockStata_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Previous wave:  `
  String get pageSpamBodyArsenalGraphBlockStata_2_Name {
    return Intl.message(
      'Previous wave:  ',
      name: 'pageSpamBodyArsenalGraphBlockStata_2_Name',
      desc: '',
      args: [],
    );
  }

  /// `12:00`
  String get pageSpamBodyArsenalGraphBlockStata_2_Value {
    return Intl.message(
      '12:00',
      name: 'pageSpamBodyArsenalGraphBlockStata_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `Next wave:  `
  String get pageSpamBodyArsenalGraphBlockStata_3_Name {
    return Intl.message(
      'Next wave:  ',
      name: 'pageSpamBodyArsenalGraphBlockStata_3_Name',
      desc: '',
      args: [],
    );
  }

  /// `21:00`
  String get pageSpamBodyArsenalGraphBlockStata_3_Value {
    return Intl.message(
      '21:00',
      name: 'pageSpamBodyArsenalGraphBlockStata_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Committed spam attacks:  `
  String get pageSpamBodyArsenalGraphBlockStata_4_Name {
    return Intl.message(
      'Committed spam attacks:  ',
      name: 'pageSpamBodyArsenalGraphBlockStata_4_Name',
      desc: '',
      args: [],
    );
  }

  /// `448`
  String get pageSpamBodyArsenalGraphBlockStata_4_Value {
    return Intl.message(
      '448',
      name: 'pageSpamBodyArsenalGraphBlockStata_4_Value',
      desc: '',
      args: [],
    );
  }

  /// `Every device with Linette installed can act as a spammer targeting the emails of internet censors (RKN, Yandex, etc.). This is a way to reach the authorities and push for the lifting of unfair restrictions.`
  String get pageSpamBodyHint {
    return Intl.message(
      'Every device with Linette installed can act as a spammer targeting the emails of internet censors (RKN, Yandex, etc.). This is a way to reach the authorities and push for the lifting of unfair restrictions.',
      name: 'pageSpamBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Spam feature settings`
  String get pageSpamBodyAction {
    return Intl.message(
      'Spam feature settings',
      name: 'pageSpamBodyAction',
      desc: '',
      args: [],
    );
  }

  /// `What is this app for?`
  String get windowHintTitle {
    return Intl.message(
      'What is this app for?',
      name: 'windowHintTitle',
      desc: '',
      args: [],
    );
  }

  /// `If you are facing issues accessing remote resources or want to keep your personal data confidential on an insecure network, one solution might be a reliable VPN connection.\n\nVPN (Virtual Private Network) is an inter-network communication technology for creating secure virtual communication channels. Encrypted traffic data is protected by cryptographic methods so that if an attacker intercepts it, decrypting it would take millions and millions of years.\n\nBesides VPN, there are many other ways to protect yourself online, such as network proxies or changing your IP address. Almost all of them share the working principles of VPN and also have a range of separate communication protocols designed for better performance in specific scenarios (corporate, personal solutions, or other specialized areas).\n\nDespite their broad capabilities, such technologies are based on simple mathematical principles and are not complicated to implement. If you wish, you can deploy your own VPN server or set up a private proxy – this is the best way to maintain control and privacy over your data.\n\nLinette is the same kind of network provider that you could become for yourself if you thoroughly study cybersecurity and the basics of programming.\n\nRemember: no one can physically perceive information, but anyone can bring to life any idea based on that information.`
  String get windowHintBody {
    return Intl.message(
      'If you are facing issues accessing remote resources or want to keep your personal data confidential on an insecure network, one solution might be a reliable VPN connection.\n\nVPN (Virtual Private Network) is an inter-network communication technology for creating secure virtual communication channels. Encrypted traffic data is protected by cryptographic methods so that if an attacker intercepts it, decrypting it would take millions and millions of years.\n\nBesides VPN, there are many other ways to protect yourself online, such as network proxies or changing your IP address. Almost all of them share the working principles of VPN and also have a range of separate communication protocols designed for better performance in specific scenarios (corporate, personal solutions, or other specialized areas).\n\nDespite their broad capabilities, such technologies are based on simple mathematical principles and are not complicated to implement. If you wish, you can deploy your own VPN server or set up a private proxy – this is the best way to maintain control and privacy over your data.\n\nLinette is the same kind of network provider that you could become for yourself if you thoroughly study cybersecurity and the basics of programming.\n\nRemember: no one can physically perceive information, but anyone can bring to life any idea based on that information.',
      name: 'windowHintBody',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get windowHintAction {
    return Intl.message('Ok', name: 'windowHintAction', desc: '', args: []);
  }

  /// `Confirm`
  String get windowConfirmationSavedConnectionsDelitionTitle {
    return Intl.message(
      'Confirm',
      name: 'windowConfirmationSavedConnectionsDelitionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Multiple connections ({num}) will be deleted from storage.`
  String windowConfirmationSavedConnectionsDelitionBody(int num) {
    return Intl.message(
      'Multiple connections ($num) will be deleted from storage.',
      name: 'windowConfirmationSavedConnectionsDelitionBody',
      desc: '',
      args: [num],
    );
  }

  /// `Cancel`
  String get windowConfirmationSavedConnectionsDelitionActionLeft {
    return Intl.message(
      'Cancel',
      name: 'windowConfirmationSavedConnectionsDelitionActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get windowConfirmationSavedConnectionsDelitionActionRight {
    return Intl.message(
      'Delete',
      name: 'windowConfirmationSavedConnectionsDelitionActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get windowConfirmationPublishedConnectionsDelitionTitle {
    return Intl.message(
      'Confirm',
      name: 'windowConfirmationPublishedConnectionsDelitionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Multiple connections ({num}) will be deleted from public access.`
  String windowConfirmationPublishedConnectionsDelitionBody(int num) {
    return Intl.message(
      'Multiple connections ($num) will be deleted from public access.',
      name: 'windowConfirmationPublishedConnectionsDelitionBody',
      desc: '',
      args: [num],
    );
  }

  /// `Cancel`
  String get windowConfirmationPublishedConnectionsDelitionActionLeft {
    return Intl.message(
      'Cancel',
      name: 'windowConfirmationPublishedConnectionsDelitionActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get windowConfirmationPublishedConnectionsDelitionActionRight {
    return Intl.message(
      'Delete',
      name: 'windowConfirmationPublishedConnectionsDelitionActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get windowConfirmationAccountExitTitle {
    return Intl.message(
      'Confirm',
      name: 'windowConfirmationAccountExitTitle',
      desc: '',
      args: [],
    );
  }

  /// `You will be logged out of your profile. Your login will remain saved on this device.`
  String get windowConfirmationAccountExitBody {
    return Intl.message(
      'You will be logged out of your profile. Your login will remain saved on this device.',
      name: 'windowConfirmationAccountExitBody',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get windowConfirmationAccountExitActionLeft {
    return Intl.message(
      'Cancel',
      name: 'windowConfirmationAccountExitActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get windowConfirmationAccountExitActionRight {
    return Intl.message(
      'Log out',
      name: 'windowConfirmationAccountExitActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get windowConfirmationAccountDeletion_1_Title {
    return Intl.message(
      'Confirm',
      name: 'windowConfirmationAccountDeletion_1_Title',
      desc: '',
      args: [],
    );
  }

  /// `Your account and all its data, including financial accounts, will be permanently deleted. Logins on all devices will become invalid.`
  String get windowConfirmationAccountDeletion_1_Body {
    return Intl.message(
      'Your account and all its data, including financial accounts, will be permanently deleted. Logins on all devices will become invalid.',
      name: 'windowConfirmationAccountDeletion_1_Body',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get windowConfirmationAccountDeletion_1_ActionLeft {
    return Intl.message(
      'Cancel',
      name: 'windowConfirmationAccountDeletion_1_ActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Delete (1/2)`
  String get windowConfirmationAccountDeletion_1_ActionRight {
    return Intl.message(
      'Delete (1/2)',
      name: 'windowConfirmationAccountDeletion_1_ActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get windowConfirmationAccountDeletion_2_Title {
    return Intl.message(
      'Confirm',
      name: 'windowConfirmationAccountDeletion_2_Title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to permanently delete your account?`
  String get windowConfirmationAccountDeletion_2_Body {
    return Intl.message(
      'Are you sure you want to permanently delete your account?',
      name: 'windowConfirmationAccountDeletion_2_Body',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get windowConfirmationAccountDeletion_2_ActionLeft {
    return Intl.message(
      'Cancel',
      name: 'windowConfirmationAccountDeletion_2_ActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Yes, delete`
  String get windowConfirmationAccountDeletion_2_ActionRight {
    return Intl.message(
      'Yes, delete',
      name: 'windowConfirmationAccountDeletion_2_ActionRight',
      desc: '',
      args: [],
    );
  }

  /// `Publication`
  String get windowPublicationTitle {
    return Intl.message(
      'Publication',
      name: 'windowPublicationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Adding`
  String get windowPublicationBodyTitle_1 {
    return Intl.message(
      'Adding',
      name: 'windowPublicationBodyTitle_1',
      desc: '',
      args: [],
    );
  }

  /// `Import connection`
  String get windowPublicationBodyAction_1_1 {
    return Intl.message(
      'Import connection',
      name: 'windowPublicationBodyAction_1_1',
      desc: '',
      args: [],
    );
  }

  /// `Connection type`
  String get windowPublicationBodyAction_1_2 {
    return Intl.message(
      'Connection type',
      name: 'windowPublicationBodyAction_1_2',
      desc: '',
      args: [],
    );
  }

  /// `VPN | OpenVPN`
  String get windowPublicationBodyAction_1_2_1 {
    return Intl.message(
      'VPN | OpenVPN',
      name: 'windowPublicationBodyAction_1_2_1',
      desc: '',
      args: [],
    );
  }

  /// `VPN | VLESS`
  String get windowPublicationBodyAction_1_2_2 {
    return Intl.message(
      'VPN | VLESS',
      name: 'windowPublicationBodyAction_1_2_2',
      desc: '',
      args: [],
    );
  }

  /// `Region`
  String get windowPublicationBodyAction_1_3 {
    return Intl.message(
      'Region',
      name: 'windowPublicationBodyAction_1_3',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands`
  String get windowPublicationBodyAction_1_3_1 {
    return Intl.message(
      'Netherlands',
      name: 'windowPublicationBodyAction_1_3_1',
      desc: '',
      args: [],
    );
  }

  /// `Finland`
  String get windowPublicationBodyAction_1_3_2 {
    return Intl.message(
      'Finland',
      name: 'windowPublicationBodyAction_1_3_2',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get windowPublicationBodyAction_1_3_3 {
    return Intl.message(
      'Germany',
      name: 'windowPublicationBodyAction_1_3_3',
      desc: '',
      args: [],
    );
  }

  /// `Key`
  String get windowPublicationBodyTextFieldHint {
    return Intl.message(
      'Key',
      name: 'windowPublicationBodyTextFieldHint',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get windowPublicationBodyTitle_2 {
    return Intl.message(
      'Price',
      name: 'windowPublicationBodyTitle_2',
      desc: '',
      args: [],
    );
  }

  /// `Ads`
  String get windowPublicationBodyAction_2_1 {
    return Intl.message(
      'Ads',
      name: 'windowPublicationBodyAction_2_1',
      desc: '',
      args: [],
    );
  }

  /// `1 / day`
  String get windowPublicationBodyAction_2_1_1 {
    return Intl.message(
      '1 / day',
      name: 'windowPublicationBodyAction_2_1_1',
      desc: '',
      args: [],
    );
  }

  /// `2 / day`
  String get windowPublicationBodyAction_2_1_2 {
    return Intl.message(
      '2 / day',
      name: 'windowPublicationBodyAction_2_1_2',
      desc: '',
      args: [],
    );
  }

  /// `3 / day`
  String get windowPublicationBodyAction_2_1_3 {
    return Intl.message(
      '3 / day',
      name: 'windowPublicationBodyAction_2_1_3',
      desc: '',
      args: [],
    );
  }

  /// `Funds`
  String get windowPublicationBodyAction_2_2 {
    return Intl.message(
      'Funds',
      name: 'windowPublicationBodyAction_2_2',
      desc: '',
      args: [],
    );
  }

  /// `10₽ / day`
  String get windowPublicationBodyAction_2_2_1 {
    return Intl.message(
      '10₽ / day',
      name: 'windowPublicationBodyAction_2_2_1',
      desc: '',
      args: [],
    );
  }

  /// `25₽ / day`
  String get windowPublicationBodyAction_2_2_2 {
    return Intl.message(
      '25₽ / day',
      name: 'windowPublicationBodyAction_2_2_2',
      desc: '',
      args: [],
    );
  }

  /// `50₽ / day`
  String get windowPublicationBodyAction_2_2_3 {
    return Intl.message(
      '50₽ / day',
      name: 'windowPublicationBodyAction_2_2_3',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get windowPublicationActionLeft {
    return Intl.message(
      'Cancel',
      name: 'windowPublicationActionLeft',
      desc: '',
      args: [],
    );
  }

  /// `Publish`
  String get windowPublicationActionRight {
    return Intl.message(
      'Publish',
      name: 'windowPublicationActionRight',
      desc: '',
      args: [],
    );
  }

  /// `App language`
  String get windowLanguageTitle {
    return Intl.message(
      'App language',
      name: 'windowLanguageTitle',
      desc: '',
      args: [],
    );
  }

  /// `Russian`
  String get windowLanguageBodyRussian {
    return Intl.message(
      'Russian',
      name: 'windowLanguageBodyRussian',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get windowLanguageBodyEnglish {
    return Intl.message(
      'English',
      name: 'windowLanguageBodyEnglish',
      desc: '',
      args: [],
    );
  }

  /// `Chinese`
  String get windowLanguageBodyChinese {
    return Intl.message(
      'Chinese',
      name: 'windowLanguageBodyChinese',
      desc: '',
      args: [],
    );
  }

  /// `Русский`
  String get windowLanguageBodyRussianNative {
    return Intl.message(
      'Русский',
      name: 'windowLanguageBodyRussianNative',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get windowLanguageBodyEnglishNative {
    return Intl.message(
      'English',
      name: 'windowLanguageBodyEnglishNative',
      desc: '',
      args: [],
    );
  }

  /// `中文`
  String get windowLanguageBodyChineseNative {
    return Intl.message(
      '中文',
      name: 'windowLanguageBodyChineseNative',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get windowLanguageAction {
    return Intl.message(
      'Done',
      name: 'windowLanguageAction',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get windowFeedbackTitle {
    return Intl.message(
      'Feedback',
      name: 'windowFeedbackTitle',
      desc: '',
      args: [],
    );
  }

  /// `Service news is published in the `
  String get windowFeedbackBody_1 {
    return Intl.message(
      'Service news is published in the ',
      name: 'windowFeedbackBody_1',
      desc: '',
      args: [],
    );
  }

  /// `official Telegram channel`
  String get windowFeedbackBody_2 {
    return Intl.message(
      'official Telegram channel',
      name: 'windowFeedbackBody_2',
      desc: '',
      args: [],
    );
  }

  /// `https://t.me/LinetteTelegramChannel`
  String get windowFeedbackBody_2_Link {
    return Intl.message(
      'https://t.me/LinetteTelegramChannel',
      name: 'windowFeedbackBody_2_Link',
      desc: '',
      args: [],
    );
  }

  /// `.`
  String get windowFeedbackBody_3 {
    return Intl.message('.', name: 'windowFeedbackBody_3', desc: '', args: []);
  }

  /// `Ok`
  String get windowFeedbackAction {
    return Intl.message('Ok', name: 'windowFeedbackAction', desc: '', args: []);
  }

  /// `App's arsenal`
  String get windowArsenalTitle {
    return Intl.message(
      'App\'s arsenal',
      name: 'windowArsenalTitle',
      desc: '',
      args: [],
    );
  }

  /// `Bypass`
  String get windowArsenalBodyTabsBypass {
    return Intl.message(
      'Bypass',
      name: 'windowArsenalBodyTabsBypass',
      desc: '',
      args: [],
    );
  }

  /// `Decentralization`
  String get windowArsenalBodyTabsDecentralization {
    return Intl.message(
      'Decentralization',
      name: 'windowArsenalBodyTabsDecentralization',
      desc: '',
      args: [],
    );
  }

  /// `Exchange`
  String get windowArsenalBodyTabsExchange {
    return Intl.message(
      'Exchange',
      name: 'windowArsenalBodyTabsExchange',
      desc: '',
      args: [],
    );
  }

  /// `Platform`
  String get windowArsenalBodyTabsPlatform {
    return Intl.message(
      'Platform',
      name: 'windowArsenalBodyTabsPlatform',
      desc: '',
      args: [],
    );
  }

  /// `Spam`
  String get windowArsenalBodyTabsSpam {
    return Intl.message(
      'Spam',
      name: 'windowArsenalBodyTabsSpam',
      desc: '',
      args: [],
    );
  }

  /// `Bypass`
  String get windowArsenalBodySectionsBypassTitle {
    return Intl.message(
      'Bypass',
      name: 'windowArsenalBodySectionsBypassTitle',
      desc: '',
      args: [],
    );
  }

  /// `When using the platform, server connections are saved locally on your device. This storage can be exported and imported as a single file. You can also set up configurations manually by entering the target server details.\n\nThe bypass feature uses saved connections to circumvent network blocks. If no working configurations remain, you can fetch new ones from the platform.`
  String get windowArsenalBodySectionsBypassInstruction {
    return Intl.message(
      'When using the platform, server connections are saved locally on your device. This storage can be exported and imported as a single file. You can also set up configurations manually by entering the target server details.\n\nThe bypass feature uses saved connections to circumvent network blocks. If no working configurations remain, you can fetch new ones from the platform.',
      name: 'windowArsenalBodySectionsBypassInstruction',
      desc: '',
      args: [],
    );
  }

  /// `View and edit saved connections`
  String get windowArsenalBodySectionsBypassAction_1 {
    return Intl.message(
      'View and edit saved connections',
      name: 'windowArsenalBodySectionsBypassAction_1',
      desc: '',
      args: [],
    );
  }

  /// `Import connections`
  String get windowArsenalBodySectionsBypassAction_2 {
    return Intl.message(
      'Import connections',
      name: 'windowArsenalBodySectionsBypassAction_2',
      desc: '',
      args: [],
    );
  }

  /// `Export connections`
  String get windowArsenalBodySectionsBypassAction_3 {
    return Intl.message(
      'Export connections',
      name: 'windowArsenalBodySectionsBypassAction_3',
      desc: '',
      args: [],
    );
  }

  /// `Automatically remove low-quality connections`
  String get windowArsenalBodySectionsBypassAction_4 {
    return Intl.message(
      'Automatically remove low-quality connections',
      name: 'windowArsenalBodySectionsBypassAction_4',
      desc: '',
      args: [],
    );
  }

  /// `Start the system on app launch`
  String get windowArsenalBodySectionsBypassAction_5 {
    return Intl.message(
      'Start the system on app launch',
      name: 'windowArsenalBodySectionsBypassAction_5',
      desc: '',
      args: [],
    );
  }

  /// `Decentralization`
  String get windowArsenalBodySectionsDecentralizationTitle {
    return Intl.message(
      'Decentralization',
      name: 'windowArsenalBodySectionsDecentralizationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Creates a decentralized mesh network in case there is no internet access at all. If you are connected to this network and a remote peer has access to the open internet, you can route your traffic through them, including downloading updates for the app.`
  String get windowArsenalBodySectionsDecentralizationInstruction {
    return Intl.message(
      'Creates a decentralized mesh network in case there is no internet access at all. If you are connected to this network and a remote peer has access to the open internet, you can route your traffic through them, including downloading updates for the app.',
      name: 'windowArsenalBodySectionsDecentralizationInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Exchange`
  String get windowArsenalBodySectionsExchangeTitle {
    return Intl.message(
      'Exchange',
      name: 'windowArsenalBodySectionsExchangeTitle',
      desc: '',
      args: [],
    );
  }

  /// `The app can connect to a distributed network to share and receive bypass data, updates, and coordination info. This helps during attacks on platform servers or when only a local intranet is available.`
  String get windowArsenalBodySectionsExchangeInstruction {
    return Intl.message(
      'The app can connect to a distributed network to share and receive bypass data, updates, and coordination info. This helps during attacks on platform servers or when only a local intranet is available.',
      name: 'windowArsenalBodySectionsExchangeInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Platform`
  String get windowArsenalBodySectionsPlatformTitle {
    return Intl.message(
      'Platform',
      name: 'windowArsenalBodySectionsPlatformTitle',
      desc: '',
      args: [],
    );
  }

  /// `Providers (developers) publish their own connections on the platform, either for free or for a fee (paid or ad-supported). Once you connect and configure the platform, new connections are saved to your device based on their uptime and the provider's rating.`
  String get windowArsenalBodySectionsPlatformInstruction {
    return Intl.message(
      'Providers (developers) publish their own connections on the platform, either for free or for a fee (paid or ad-supported). Once you connect and configure the platform, new connections are saved to your device based on their uptime and the provider\'s rating.',
      name: 'windowArsenalBodySectionsPlatformInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Spam`
  String get windowArsenalBodySectionsSpamTitle {
    return Intl.message(
      'Spam',
      name: 'windowArsenalBodySectionsSpamTitle',
      desc: '',
      args: [],
    );
  }

  /// `Every device with Linette installed can act as a mail sender targeting internet censors (RKN, Yandex, etc.). Using the platform, exchange, and decentralization mechanisms, devices can coordinate to send emails simultaneously. This helps reach the authorities and push back against unfair restrictions, allowing millions of people to voice their opinions with a higher chance of success.\n\nYou can customize the email body by choosing between a collective template or your own text.`
  String get windowArsenalBodySectionsSpamInstruction {
    return Intl.message(
      'Every device with Linette installed can act as a mail sender targeting internet censors (RKN, Yandex, etc.). Using the platform, exchange, and decentralization mechanisms, devices can coordinate to send emails simultaneously. This helps reach the authorities and push back against unfair restrictions, allowing millions of people to voice their opinions with a higher chance of success.\n\nYou can customize the email body by choosing between a collective template or your own text.',
      name: 'windowArsenalBodySectionsSpamInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Email type`
  String get windowArsenalBodySectionsSpamAction_1_1 {
    return Intl.message(
      'Email type',
      name: 'windowArsenalBodySectionsSpamAction_1_1',
      desc: '',
      args: [],
    );
  }

  /// `Collective`
  String get windowArsenalBodySectionsSpamAction_1_2_1 {
    return Intl.message(
      'Collective',
      name: 'windowArsenalBodySectionsSpamAction_1_2_1',
      desc: '',
      args: [],
    );
  }

  /// `Individual`
  String get windowArsenalBodySectionsSpamAction_1_2_2 {
    return Intl.message(
      'Individual',
      name: 'windowArsenalBodySectionsSpamAction_1_2_2',
      desc: '',
      args: [],
    );
  }

  /// `Email content`
  String get windowArsenalBodySectionsSpamAction_2_1 {
    return Intl.message(
      'Email content',
      name: 'windowArsenalBodySectionsSpamAction_2_1',
      desc: '',
      args: [],
    );
  }

  /// `Letter 1`
  String get windowArsenalBodySectionsSpamAction_2_2_1 {
    return Intl.message(
      'Letter 1',
      name: 'windowArsenalBodySectionsSpamAction_2_2_1',
      desc: '',
      args: [],
    );
  }

  /// `Letter 2`
  String get windowArsenalBodySectionsSpamAction_2_2_2 {
    return Intl.message(
      'Letter 2',
      name: 'windowArsenalBodySectionsSpamAction_2_2_2',
      desc: '',
      args: [],
    );
  }

  /// `Sending method`
  String get windowArsenalBodySectionsSpamAction_3_1 {
    return Intl.message(
      'Sending method',
      name: 'windowArsenalBodySectionsSpamAction_3_1',
      desc: '',
      args: [],
    );
  }

  /// `Synchronously`
  String get windowArsenalBodySectionsSpamAction_3_2_1 {
    return Intl.message(
      'Synchronously',
      name: 'windowArsenalBodySectionsSpamAction_3_2_1',
      desc: '',
      args: [],
    );
  }

  /// `Randomly`
  String get windowArsenalBodySectionsSpamAction_3_2_2 {
    return Intl.message(
      'Randomly',
      name: 'windowArsenalBodySectionsSpamAction_3_2_2',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get windowArsenalAction {
    return Intl.message(
      'Done',
      name: 'windowArsenalAction',
      desc: '',
      args: [],
    );
  }

  /// `Network parameters`
  String get windowNetTitle {
    return Intl.message(
      'Network parameters',
      name: 'windowNetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Connection status`
  String get windowNetBodyParametersBlock_1_Title {
    return Intl.message(
      'Connection status',
      name: 'windowNetBodyParametersBlock_1_Title',
      desc: '',
      args: [],
    );
  }

  /// `Active connection:`
  String get windowNetBodyParametersBlock_1_Parameter_1_Stata {
    return Intl.message(
      'Active connection:',
      name: 'windowNetBodyParametersBlock_1_Parameter_1_Stata',
      desc: '',
      args: [],
    );
  }

  /// `WiFi`
  String get windowNetBodyParametersBlock_1_Parameter_1_Value {
    return Intl.message(
      'WiFi',
      name: 'windowNetBodyParametersBlock_1_Parameter_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Mobile network:`
  String get windowNetBodyParametersBlock_1_Parameter_2_Stata {
    return Intl.message(
      'Mobile network:',
      name: 'windowNetBodyParametersBlock_1_Parameter_2_Stata',
      desc: '',
      args: [],
    );
  }

  /// `4G`
  String get windowNetBodyParametersBlock_1_Parameter_2_Value {
    return Intl.message(
      '4G',
      name: 'windowNetBodyParametersBlock_1_Parameter_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `Telecom operator:`
  String get windowNetBodyParametersBlock_1_Parameter_3_Stata {
    return Intl.message(
      'Telecom operator:',
      name: 'windowNetBodyParametersBlock_1_Parameter_3_Stata',
      desc: '',
      args: [],
    );
  }

  /// `Megafon`
  String get windowNetBodyParametersBlock_1_Parameter_3_Value {
    return Intl.message(
      'Megafon',
      name: 'windowNetBodyParametersBlock_1_Parameter_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Internet access:`
  String get windowNetBodyParametersBlock_1_Parameter_4_Stata {
    return Intl.message(
      'Internet access:',
      name: 'windowNetBodyParametersBlock_1_Parameter_4_Stata',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get windowNetBodyParametersBlock_1_Parameter_4_Value {
    return Intl.message(
      'Available',
      name: 'windowNetBodyParametersBlock_1_Parameter_4_Value',
      desc: '',
      args: [],
    );
  }

  /// `Wi-Fi network settings`
  String get windowNetBodyParametersBlock_2_Title {
    return Intl.message(
      'Wi-Fi network settings',
      name: 'windowNetBodyParametersBlock_2_Title',
      desc: '',
      args: [],
    );
  }

  /// `SSID:`
  String get windowNetBodyParametersBlock_2_Parameter_1_Stata {
    return Intl.message(
      'SSID:',
      name: 'windowNetBodyParametersBlock_2_Parameter_1_Stata',
      desc: '',
      args: [],
    );
  }

  /// `TP-Link_S25`
  String get windowNetBodyParametersBlock_2_Parameter_1_Value {
    return Intl.message(
      'TP-Link_S25',
      name: 'windowNetBodyParametersBlock_2_Parameter_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `BSSID:`
  String get windowNetBodyParametersBlock_2_Parameter_2_Stata {
    return Intl.message(
      'BSSID:',
      name: 'windowNetBodyParametersBlock_2_Parameter_2_Stata',
      desc: '',
      args: [],
    );
  }

  /// `98:BD:80:84:D5:D2`
  String get windowNetBodyParametersBlock_2_Parameter_2_Value {
    return Intl.message(
      '98:BD:80:84:D5:D2',
      name: 'windowNetBodyParametersBlock_2_Parameter_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `Frequency range:`
  String get windowNetBodyParametersBlock_2_Parameter_3_Stata {
    return Intl.message(
      'Frequency range:',
      name: 'windowNetBodyParametersBlock_2_Parameter_3_Stata',
      desc: '',
      args: [],
    );
  }

  /// `2.4 GHz`
  String get windowNetBodyParametersBlock_2_Parameter_3_Value {
    return Intl.message(
      '2.4 GHz',
      name: 'windowNetBodyParametersBlock_2_Parameter_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Network channel number:`
  String get windowNetBodyParametersBlock_2_Parameter_4_Stata {
    return Intl.message(
      'Network channel number:',
      name: 'windowNetBodyParametersBlock_2_Parameter_4_Stata',
      desc: '',
      args: [],
    );
  }

  /// `21`
  String get windowNetBodyParametersBlock_2_Parameter_4_Value {
    return Intl.message(
      '21',
      name: 'windowNetBodyParametersBlock_2_Parameter_4_Value',
      desc: '',
      args: [],
    );
  }

  /// `RSSI:`
  String get windowNetBodyParametersBlock_2_Parameter_5_Stata {
    return Intl.message(
      'RSSI:',
      name: 'windowNetBodyParametersBlock_2_Parameter_5_Stata',
      desc: '',
      args: [],
    );
  }

  /// `95%`
  String get windowNetBodyParametersBlock_2_Parameter_5_Value {
    return Intl.message(
      '95%',
      name: 'windowNetBodyParametersBlock_2_Parameter_5_Value',
      desc: '',
      args: [],
    );
  }

  /// `Connection speed:`
  String get windowNetBodyParametersBlock_2_Parameter_6_Stata {
    return Intl.message(
      'Connection speed:',
      name: 'windowNetBodyParametersBlock_2_Parameter_6_Stata',
      desc: '',
      args: [],
    );
  }

  /// `150 Mbps`
  String get windowNetBodyParametersBlock_2_Parameter_6_Value {
    return Intl.message(
      '150 Mbps',
      name: 'windowNetBodyParametersBlock_2_Parameter_6_Value',
      desc: '',
      args: [],
    );
  }

  /// `IP addressing and routing`
  String get windowNetBodyParametersBlock_3_Title {
    return Intl.message(
      'IP addressing and routing',
      name: 'windowNetBodyParametersBlock_3_Title',
      desc: '',
      args: [],
    );
  }

  /// `Local IPv4 address:`
  String get windowNetBodyParametersBlock_3_Parameter_1_Stata {
    return Intl.message(
      'Local IPv4 address:',
      name: 'windowNetBodyParametersBlock_3_Parameter_1_Stata',
      desc: '',
      args: [],
    );
  }

  /// `192.168.1.45`
  String get windowNetBodyParametersBlock_3_Parameter_1_Value {
    return Intl.message(
      '192.168.1.45',
      name: 'windowNetBodyParametersBlock_3_Parameter_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Local IPv6 address:`
  String get windowNetBodyParametersBlock_3_Parameter_2_Stata {
    return Intl.message(
      'Local IPv6 address:',
      name: 'windowNetBodyParametersBlock_3_Parameter_2_Stata',
      desc: '',
      args: [],
    );
  }

  /// `-`
  String get windowNetBodyParametersBlock_3_Parameter_2_Value {
    return Intl.message(
      '-',
      name: 'windowNetBodyParametersBlock_3_Parameter_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `External IP address:`
  String get windowNetBodyParametersBlock_3_Parameter_3_Stata {
    return Intl.message(
      'External IP address:',
      name: 'windowNetBodyParametersBlock_3_Parameter_3_Stata',
      desc: '',
      args: [],
    );
  }

  /// `43.38.6.38`
  String get windowNetBodyParametersBlock_3_Parameter_3_Value {
    return Intl.message(
      '43.38.6.38',
      name: 'windowNetBodyParametersBlock_3_Parameter_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Subnet mask:`
  String get windowNetBodyParametersBlock_3_Parameter_4_Stata {
    return Intl.message(
      'Subnet mask:',
      name: 'windowNetBodyParametersBlock_3_Parameter_4_Stata',
      desc: '',
      args: [],
    );
  }

  /// `255.255.255.0`
  String get windowNetBodyParametersBlock_3_Parameter_4_Value {
    return Intl.message(
      '255.255.255.0',
      name: 'windowNetBodyParametersBlock_3_Parameter_4_Value',
      desc: '',
      args: [],
    );
  }

  /// `Default gateway:`
  String get windowNetBodyParametersBlock_3_Parameter_5_Stata {
    return Intl.message(
      'Default gateway:',
      name: 'windowNetBodyParametersBlock_3_Parameter_5_Stata',
      desc: '',
      args: [],
    );
  }

  /// `192.168.1.1`
  String get windowNetBodyParametersBlock_3_Parameter_5_Value {
    return Intl.message(
      '192.168.1.1',
      name: 'windowNetBodyParametersBlock_3_Parameter_5_Value',
      desc: '',
      args: [],
    );
  }

  /// `Communication interface:`
  String get windowNetBodyParametersBlock_3_Parameter_6_Stata {
    return Intl.message(
      'Communication interface:',
      name: 'windowNetBodyParametersBlock_3_Parameter_6_Stata',
      desc: '',
      args: [],
    );
  }

  /// `wlan0`
  String get windowNetBodyParametersBlock_3_Parameter_6_Value {
    return Intl.message(
      'wlan0',
      name: 'windowNetBodyParametersBlock_3_Parameter_6_Value',
      desc: '',
      args: [],
    );
  }

  /// `Domain Name System`
  String get windowNetBodyParametersBlock_4_Title {
    return Intl.message(
      'Domain Name System',
      name: 'windowNetBodyParametersBlock_4_Title',
      desc: '',
      args: [],
    );
  }

  /// `DNS servers:`
  String get windowNetBodyParametersBlock_4_Parameter_1_Stata {
    return Intl.message(
      'DNS servers:',
      name: 'windowNetBodyParametersBlock_4_Parameter_1_Stata',
      desc: '',
      args: [],
    );
  }

  /// `8.8.8.8, 1.1.1.1`
  String get windowNetBodyParametersBlock_4_Parameter_1_Value {
    return Intl.message(
      '8.8.8.8, 1.1.1.1',
      name: 'windowNetBodyParametersBlock_4_Parameter_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Private DNS Status:`
  String get windowNetBodyParametersBlock_4_Parameter_2_Stata {
    return Intl.message(
      'Private DNS Status:',
      name: 'windowNetBodyParametersBlock_4_Parameter_2_Stata',
      desc: '',
      args: [],
    );
  }

  /// `DoH is enabled`
  String get windowNetBodyParametersBlock_4_Parameter_2_Value {
    return Intl.message(
      'DoH is enabled',
      name: 'windowNetBodyParametersBlock_4_Parameter_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `DNS Provider:`
  String get windowNetBodyParametersBlock_4_Parameter_3_Stata {
    return Intl.message(
      'DNS Provider:',
      name: 'windowNetBodyParametersBlock_4_Parameter_3_Stata',
      desc: '',
      args: [],
    );
  }

  /// `Google DNS`
  String get windowNetBodyParametersBlock_4_Parameter_3_Value {
    return Intl.message(
      'Google DNS',
      name: 'windowNetBodyParametersBlock_4_Parameter_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Bypass and Restriction Control`
  String get windowNetBodyParametersBlock_5_Title {
    return Intl.message(
      'Bypass and Restriction Control',
      name: 'windowNetBodyParametersBlock_5_Title',
      desc: '',
      args: [],
    );
  }

  /// `VPN connection status:`
  String get windowNetBodyParametersBlock_5_Parameter_1_Stata {
    return Intl.message(
      'VPN connection status:',
      name: 'windowNetBodyParametersBlock_5_Parameter_1_Stata',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get windowNetBodyParametersBlock_5_Parameter_1_Value {
    return Intl.message(
      'Active',
      name: 'windowNetBodyParametersBlock_5_Parameter_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `VPN interface name:`
  String get windowNetBodyParametersBlock_5_Parameter_2_Stata {
    return Intl.message(
      'VPN interface name:',
      name: 'windowNetBodyParametersBlock_5_Parameter_2_Stata',
      desc: '',
      args: [],
    );
  }

  /// `tun0`
  String get windowNetBodyParametersBlock_5_Parameter_2_Value {
    return Intl.message(
      'tun0',
      name: 'windowNetBodyParametersBlock_5_Parameter_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `System proxy:`
  String get windowNetBodyParametersBlock_5_Parameter_3_Stata {
    return Intl.message(
      'System proxy:',
      name: 'windowNetBodyParametersBlock_5_Parameter_3_Stata',
      desc: '',
      args: [],
    );
  }

  /// `-`
  String get windowNetBodyParametersBlock_5_Parameter_3_Value {
    return Intl.message(
      '-',
      name: 'windowNetBodyParametersBlock_5_Parameter_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Location:`
  String get windowNetBodyParametersBlock_5_Parameter_4_Stata {
    return Intl.message(
      'Location:',
      name: 'windowNetBodyParametersBlock_5_Parameter_4_Stata',
      desc: '',
      args: [],
    );
  }

  /// `Russia, Moscow`
  String get windowNetBodyParametersBlock_5_Parameter_4_Value {
    return Intl.message(
      'Russia, Moscow',
      name: 'windowNetBodyParametersBlock_5_Parameter_4_Value',
      desc: '',
      args: [],
    );
  }

  /// `IP address type:`
  String get windowNetBodyParametersBlock_5_Parameter_5_Stata {
    return Intl.message(
      'IP address type:',
      name: 'windowNetBodyParametersBlock_5_Parameter_5_Stata',
      desc: '',
      args: [],
    );
  }

  /// `VPN`
  String get windowNetBodyParametersBlock_5_Parameter_5_Value {
    return Intl.message(
      'VPN',
      name: 'windowNetBodyParametersBlock_5_Parameter_5_Value',
      desc: '',
      args: [],
    );
  }

  /// `Network quality metrics`
  String get windowNetBodyParametersBlock_6_Title {
    return Intl.message(
      'Network quality metrics',
      name: 'windowNetBodyParametersBlock_6_Title',
      desc: '',
      args: [],
    );
  }

  /// `Ping:`
  String get windowNetBodyParametersBlock_6_Parameter_1_Stata {
    return Intl.message(
      'Ping:',
      name: 'windowNetBodyParametersBlock_6_Parameter_1_Stata',
      desc: '',
      args: [],
    );
  }

  /// `10ms`
  String get windowNetBodyParametersBlock_6_Parameter_1_Value {
    return Intl.message(
      '10ms',
      name: 'windowNetBodyParametersBlock_6_Parameter_1_Value',
      desc: '',
      args: [],
    );
  }

  /// `Packet loss:`
  String get windowNetBodyParametersBlock_6_Parameter_2_Stata {
    return Intl.message(
      'Packet loss:',
      name: 'windowNetBodyParametersBlock_6_Parameter_2_Stata',
      desc: '',
      args: [],
    );
  }

  /// `5%`
  String get windowNetBodyParametersBlock_6_Parameter_2_Value {
    return Intl.message(
      '5%',
      name: 'windowNetBodyParametersBlock_6_Parameter_2_Value',
      desc: '',
      args: [],
    );
  }

  /// `MTU:`
  String get windowNetBodyParametersBlock_6_Parameter_3_Stata {
    return Intl.message(
      'MTU:',
      name: 'windowNetBodyParametersBlock_6_Parameter_3_Stata',
      desc: '',
      args: [],
    );
  }

  /// `1500`
  String get windowNetBodyParametersBlock_6_Parameter_3_Value {
    return Intl.message(
      '1500',
      name: 'windowNetBodyParametersBlock_6_Parameter_3_Value',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get windowNetAction {
    return Intl.message('Ok', name: 'windowNetAction', desc: '', args: []);
  }

  /// `Account`
  String get windowAccountNotEnteredTitle {
    return Intl.message(
      'Account',
      name: 'windowAccountNotEnteredTitle',
      desc: '',
      args: [],
    );
  }

  /// `Login / Register`
  String get windowAccountNotEnteredBodyTitle {
    return Intl.message(
      'Login / Register',
      name: 'windowAccountNotEnteredBodyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get windowAccountNotEnteredBodyTextFieldLogin {
    return Intl.message(
      'Login',
      name: 'windowAccountNotEnteredBodyTextFieldLogin',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get windowAccountNotEnteredBodyTextFieldPassword {
    return Intl.message(
      'Password',
      name: 'windowAccountNotEnteredBodyTextFieldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get windowAccountNotEnteredBodyHint_1 {
    return Intl.message(
      'Or',
      name: 'windowAccountNotEnteredBodyHint_1',
      desc: '',
      args: [],
    );
  }

  /// `Login via Google`
  String get windowAccountNotEnteredBodyHint_2 {
    return Intl.message(
      'Login via Google',
      name: 'windowAccountNotEnteredBodyHint_2',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get windowAccountNotEnteredAction {
    return Intl.message(
      'Next',
      name: 'windowAccountNotEnteredAction',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get windowAccountEnteredTitle {
    return Intl.message(
      'Account',
      name: 'windowAccountEnteredTitle',
      desc: '',
      args: [],
    );
  }

  /// `@nyan_cat`
  String get windowAccountEnteredBodyUserName {
    return Intl.message(
      '@nyan_cat',
      name: 'windowAccountEnteredBodyUserName',
      desc: '',
      args: [],
    );
  }

  /// `{num, plural, one{{num} subscriber} other{{num} subscribers}}`
  String windowAccountEnteredBodyUserUsersNum(int num) {
    return Intl.plural(
      num,
      one: '$num subscriber',
      other: '$num subscribers',
      name: 'windowAccountEnteredBodyUserUsersNum',
      desc: '',
      args: [num],
    );
  }

  /// `Saved connections`
  String get windowAccountEnteredBodyActionsSavedConnections {
    return Intl.message(
      'Saved connections',
      name: 'windowAccountEnteredBodyActionsSavedConnections',
      desc: '',
      args: [],
    );
  }

  /// `Published connections`
  String get windowAccountEnteredBodyActionsPublishedConnections {
    return Intl.message(
      'Published connections',
      name: 'windowAccountEnteredBodyActionsPublishedConnections',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get windowAccountEnteredBodyActionsExit {
    return Intl.message(
      'Log out',
      name: 'windowAccountEnteredBodyActionsExit',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get windowAccountEnteredBodyActionsDeleteAccount {
    return Intl.message(
      'Delete account',
      name: 'windowAccountEnteredBodyActionsDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get windowAccountEnteredAction {
    return Intl.message(
      'Done',
      name: 'windowAccountEnteredAction',
      desc: '',
      args: [],
    );
  }

  /// `Wallet`
  String get windowWalletTitle {
    return Intl.message(
      'Wallet',
      name: 'windowWalletTitle',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get windowWalletBalanceTitle {
    return Intl.message(
      'Balance',
      name: 'windowWalletBalanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `💵 150₽`
  String get windowWalletBalanceTableTopLeftAmount {
    return Intl.message(
      '💵 150₽',
      name: 'windowWalletBalanceTableTopLeftAmount',
      desc: '',
      args: [],
    );
  }

  /// `Funds`
  String get windowWalletBalanceTableTopLeftDescription {
    return Intl.message(
      'Funds',
      name: 'windowWalletBalanceTableTopLeftDescription',
      desc: '',
      args: [],
    );
  }

  /// `📢 3`
  String get windowWalletBalanceTableTopRightAmount {
    return Intl.message(
      '📢 3',
      name: 'windowWalletBalanceTableTopRightAmount',
      desc: '',
      args: [],
    );
  }

  /// `Ads`
  String get windowWalletBalanceTableTopRightDescription {
    return Intl.message(
      'Ads',
      name: 'windowWalletBalanceTableTopRightDescription',
      desc: '',
      args: [],
    );
  }

  /// `⏳ ~3 days`
  String get windowWalletBalanceTableBottomAmount {
    return Intl.message(
      '⏳ ~3 days',
      name: 'windowWalletBalanceTableBottomAmount',
      desc: '',
      args: [],
    );
  }

  /// `Usage time`
  String get windowWalletBalanceTableBottomDescription {
    return Intl.message(
      'Usage time',
      name: 'windowWalletBalanceTableBottomDescription',
      desc: '',
      args: [],
    );
  }

  /// `Accumulate ads`
  String get windowWalletBalanceActionAccumulate {
    return Intl.message(
      'Accumulate ads',
      name: 'windowWalletBalanceActionAccumulate',
      desc: '',
      args: [],
    );
  }

  /// `Top up`
  String get windowWalletBalanceActionTopUp {
    return Intl.message(
      'Top up',
      name: 'windowWalletBalanceActionTopUp',
      desc: '',
      args: [],
    );
  }

  /// `Income`
  String get windowWalletIncomeTitle {
    return Intl.message(
      'Income',
      name: 'windowWalletIncomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `💵 7558₽`
  String get windowWalletIncomeTableTopLeftAmount {
    return Intl.message(
      '💵 7558₽',
      name: 'windowWalletIncomeTableTopLeftAmount',
      desc: '',
      args: [],
    );
  }

  /// `Accumulated`
  String get windowWalletIncomeTableTopLeftDescription {
    return Intl.message(
      'Accumulated',
      name: 'windowWalletIncomeTableTopLeftDescription',
      desc: '',
      args: [],
    );
  }

  /// `💵 ~109₽`
  String get windowWalletIncomeTableTopRightAmount {
    return Intl.message(
      '💵 ~109₽',
      name: 'windowWalletIncomeTableTopRightAmount',
      desc: '',
      args: [],
    );
  }

  /// `Per day`
  String get windowWalletIncomeTableTopRightDescription {
    return Intl.message(
      'Per day',
      name: 'windowWalletIncomeTableTopRightDescription',
      desc: '',
      args: [],
    );
  }

  /// ``
  String get windowWalletIncomeTableBottomAmount {
    return Intl.message(
      '',
      name: 'windowWalletIncomeTableBottomAmount',
      desc: '',
      args: [],
    );
  }

  /// ``
  String get windowWalletIncomeTableBottomDescription {
    return Intl.message(
      '',
      name: 'windowWalletIncomeTableBottomDescription',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get windowWalletIncomeActionWithdraw {
    return Intl.message(
      'Withdraw',
      name: 'windowWalletIncomeActionWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get windowWalletAction {
    return Intl.message('Done', name: 'windowWalletAction', desc: '', args: []);
  }

  /// `Bypass`
  String get menuControllerController_1 {
    return Intl.message(
      'Bypass',
      name: 'menuControllerController_1',
      desc: '',
      args: [],
    );
  }

  /// `Platform`
  String get menuControllerController_2 {
    return Intl.message(
      'Platform',
      name: 'menuControllerController_2',
      desc: '',
      args: [],
    );
  }

  /// `Exchange`
  String get menuControllerController_3 {
    return Intl.message(
      'Exchange',
      name: 'menuControllerController_3',
      desc: '',
      args: [],
    );
  }

  /// `Decentralization`
  String get menuControllerController_4 {
    return Intl.message(
      'Decentralization',
      name: 'menuControllerController_4',
      desc: '',
      args: [],
    );
  }

  /// `Spam`
  String get menuControllerController_5 {
    return Intl.message(
      'Spam',
      name: 'menuControllerController_5',
      desc: '',
      args: [],
    );
  }

  /// `Colored indicators show the activity of app modes.`
  String get menuControllerHint {
    return Intl.message(
      'Colored indicators show the activity of app modes.',
      name: 'menuControllerHint',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get menuActionsUser {
    return Intl.message('Search', name: 'menuActionsUser', desc: '', args: []);
  }

  /// `Connect`
  String get menuActionsConnection_1 {
    return Intl.message(
      'Connect',
      name: 'menuActionsConnection_1',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get menuActionsConnection_2 {
    return Intl.message(
      'Save',
      name: 'menuActionsConnection_2',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Texts> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Texts> load(Locale locale) => Texts.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
