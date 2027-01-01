// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh locale. All the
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
  String get localeName => 'zh';

  static String m0(num) => "${num}";

  static String m1(num) => "${num}";

  static String m2(address) => "IP：${address}";

  static String m3(days, hours, minutes, seconds) =>
      "运行时间：${days}天${hours}时${minutes}分${seconds}秒";

  static String m4(hours, minutes, seconds) =>
      "运行时间：${hours}时${minutes}分${seconds}秒";

  static String m5(minutes, seconds) => "运行时间：${minutes}分${seconds}秒";

  static String m6(seconds) => "运行时间：${seconds}秒";

  static String m7(num) => "更多 (${num})";

  static String m8(num) => "${num}台服务器";

  static String m9(num) => "删除 (${num})";

  static String m10(num) => "更多 (${num})";

  static String m11(num) => "${num}台服务器在线";

  static String m12(num) => "${num}台服务器";

  static String m13(num) => "删除 (${num})";

  static String m14(num) => "${num}位订阅者";

  static String m15(num) => "将从公开访问中删除多个连接（${num}）。";

  static String m16(num) => "将从存储中删除多个连接（${num}）。";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("Linette"),
    "menuActionsConnection_1": MessageLookupByLibrary.simpleMessage("连接"),
    "menuActionsConnection_2": MessageLookupByLibrary.simpleMessage("保存"),
    "menuActionsUser": MessageLookupByLibrary.simpleMessage("搜索"),
    "menuControllerController_1": MessageLookupByLibrary.simpleMessage("绕过"),
    "menuControllerController_2": MessageLookupByLibrary.simpleMessage("平台"),
    "menuControllerController_3": MessageLookupByLibrary.simpleMessage("交换"),
    "menuControllerController_4": MessageLookupByLibrary.simpleMessage("去中心化"),
    "menuControllerController_5": MessageLookupByLibrary.simpleMessage("邮件群发"),
    "menuControllerHint": MessageLookupByLibrary.simpleMessage(
      "彩色指示灯显示应用模式的运行状态。",
    ),
    "pageControlAppBar": MessageLookupByLibrary.simpleMessage("控制面板"),
    "pageControlBodyArsenalBlocksDecentralizationStata_1_Name":
        MessageLookupByLibrary.simpleMessage("参与者："),
    "pageControlBodyArsenalBlocksDecentralizationStata_1_Value":
        MessageLookupByLibrary.simpleMessage("1.4万"),
    "pageControlBodyArsenalBlocksDecentralizationStata_2_Name":
        MessageLookupByLibrary.simpleMessage("稳定性："),
    "pageControlBodyArsenalBlocksDecentralizationStata_2_Value":
        MessageLookupByLibrary.simpleMessage("71%"),
    "pageControlBodyArsenalBlocksDecentralizationTitle":
        MessageLookupByLibrary.simpleMessage("去中心化"),
    "pageControlBodyArsenalBlocksExchangeStata_1_Name":
        MessageLookupByLibrary.simpleMessage("参与者："),
    "pageControlBodyArsenalBlocksExchangeStata_1_Value":
        MessageLookupByLibrary.simpleMessage("37.1万"),
    "pageControlBodyArsenalBlocksExchangeStata_2_Name":
        MessageLookupByLibrary.simpleMessage("稳定性："),
    "pageControlBodyArsenalBlocksExchangeStata_2_Value":
        MessageLookupByLibrary.simpleMessage("83%"),
    "pageControlBodyArsenalBlocksExchangeTitle":
        MessageLookupByLibrary.simpleMessage("数据交换"),
    "pageControlBodyArsenalBlocksSpamStata_1_Name":
        MessageLookupByLibrary.simpleMessage("参与者："),
    "pageControlBodyArsenalBlocksSpamStata_1_Value":
        MessageLookupByLibrary.simpleMessage("5万"),
    "pageControlBodyArsenalBlocksSpamStata_2_Name":
        MessageLookupByLibrary.simpleMessage("总攻击次数："),
    "pageControlBodyArsenalBlocksSpamStata_2_Value":
        MessageLookupByLibrary.simpleMessage("448"),
    "pageControlBodyArsenalBlocksSpamTitle":
        MessageLookupByLibrary.simpleMessage("RKN 邮件群发"),
    "pageControlBodyConnectionsBlocksPublishedStata_1_Name":
        MessageLookupByLibrary.simpleMessage("可用："),
    "pageControlBodyConnectionsBlocksPublishedStata_1_Value":
        MessageLookupByLibrary.simpleMessage("47%"),
    "pageControlBodyConnectionsBlocksPublishedStata_2_Name":
        MessageLookupByLibrary.simpleMessage("订阅者："),
    "pageControlBodyConnectionsBlocksPublishedStata_2_Value":
        MessageLookupByLibrary.simpleMessage("127"),
    "pageControlBodyConnectionsBlocksPublishedTitle":
        MessageLookupByLibrary.simpleMessage("已发布的连接"),
    "pageControlBodyConnectionsBlocksPublishedValue": m0,
    "pageControlBodyConnectionsBlocksSavedStata_1_Name":
        MessageLookupByLibrary.simpleMessage("可用："),
    "pageControlBodyConnectionsBlocksSavedStata_1_Value":
        MessageLookupByLibrary.simpleMessage("76%"),
    "pageControlBodyConnectionsBlocksSavedStata_2_Name":
        MessageLookupByLibrary.simpleMessage("已更新："),
    "pageControlBodyConnectionsBlocksSavedStata_2_Value":
        MessageLookupByLibrary.simpleMessage("3天前"),
    "pageControlBodyConnectionsBlocksSavedTitle":
        MessageLookupByLibrary.simpleMessage("已保存的连接"),
    "pageControlBodyConnectionsBlocksSavedValue": m1,
    "pageControlBodySearchFilterOptionsVariantDefault":
        MessageLookupByLibrary.simpleMessage("无"),
    "pageControlBodySearchFilterOptions_1":
        MessageLookupByLibrary.simpleMessage("地区"),
    "pageControlBodySearchFilterOptions_1_Variant_1":
        MessageLookupByLibrary.simpleMessage("荷兰"),
    "pageControlBodySearchFilterOptions_1_Variant_2":
        MessageLookupByLibrary.simpleMessage("芬兰"),
    "pageControlBodySearchFilterOptions_1_Variant_3":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageControlBodySearchFilterOptions_2":
        MessageLookupByLibrary.simpleMessage("延迟"),
    "pageControlBodySearchFilterOptions_2_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 100毫秒"),
    "pageControlBodySearchFilterOptions_2_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 500毫秒"),
    "pageControlBodySearchFilterOptions_2_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 2500毫秒"),
    "pageControlBodySearchFilterOptions_3":
        MessageLookupByLibrary.simpleMessage("在线时长"),
    "pageControlBodySearchFilterOptions_3_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 1小时"),
    "pageControlBodySearchFilterOptions_3_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 24小时"),
    "pageControlBodySearchFilterOptions_3_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 96小时"),
    "pageControlBodySearchFilterOptions_4":
        MessageLookupByLibrary.simpleMessage("价格"),
    "pageControlBodySearchFilterOptions_4_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 5₽"),
    "pageControlBodySearchFilterOptions_4_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 15₽"),
    "pageControlBodySearchFilterOptions_4_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 25₽"),
    "pageControlBodySearchHint": MessageLookupByLibrary.simpleMessage("搜索"),
    "pageControlBodyTipAction": MessageLookupByLibrary.simpleMessage(
      "平台功能已禁用。\n更改",
    ),
    "pageControlFloatingActionButton": MessageLookupByLibrary.simpleMessage(
      "发布",
    ),
    "pageDecentralizationAppBar": MessageLookupByLibrary.simpleMessage("去中心化"),
    "pageDecentralizationBodyAction": MessageLookupByLibrary.simpleMessage(
      "去中心化功能设置",
    ),
    "pageDecentralizationBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("参与者："),
    "pageDecentralizationBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("1.4万"),
    "pageDecentralizationBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("网络稳定性："),
    "pageDecentralizationBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("71%"),
    "pageDecentralizationBodyArsenalGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("网络活跃度"),
    "pageDecentralizationBodyHint": MessageLookupByLibrary.simpleMessage(
      "在完全没有互联网连接的情况下构建去中心化互联网网络。如果您已连接到去中心化网络，且其中某个远程成员拥有自由互联网的访问权限，您就可以通过该中间节点接入互联网，包括更新应用数据。",
    ),
    "pageExchangeAppBar": MessageLookupByLibrary.simpleMessage("交换"),
    "pageExchangeBodyAction": MessageLookupByLibrary.simpleMessage("交换功能设置"),
    "pageExchangeBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("参与者："),
    "pageExchangeBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("37.1万"),
    "pageExchangeBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("节点稳定性："),
    "pageExchangeBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("83%"),
    "pageExchangeBodyArsenalGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("节点活跃度"),
    "pageExchangeBodyHint": MessageLookupByLibrary.simpleMessage(
      "应用可以连接到分布式网络，以分享和接收用于绕过限制、更新和协调的数据。这在平台服务器遭受攻击或仅区域内网络可用时非常有帮助。",
    ),
    "pageHomeAppBar": MessageLookupByLibrary.simpleMessage("Linette"),
    "pageHomeBodyBottom": MessageLookupByLibrary.simpleMessage("无连接"),
    "pageHomeBodyBottomBar_1": MessageLookupByLibrary.simpleMessage("了解更多"),
    "pageHomeBodyBottomBar_2": MessageLookupByLibrary.simpleMessage(
      "关于为绕过限制而创建的服务。",
    ),
    "pageHomeBodyCenterGoFinland": MessageLookupByLibrary.simpleMessage(
      "芬兰  |  tropic_rain",
    ),
    "pageHomeBodyCenterGoGermany": MessageLookupByLibrary.simpleMessage(
      "德国  |  tropic_rain",
    ),
    "pageHomeBodyCenterGoNetherlands": MessageLookupByLibrary.simpleMessage(
      "荷兰  |  tropic_rain",
    ),
    "pageHomeBodyCenterTapToConnect": MessageLookupByLibrary.simpleMessage(
      "点击启动系统",
    ),
    "pageHomeBodyCenterTapToDisconnect": MessageLookupByLibrary.simpleMessage(
      "点击关闭系统",
    ),
    "pageHomeBodyTopConnectionAutoConnecting":
        MessageLookupByLibrary.simpleMessage("自动连接"),
    "pageHomeBodyTopConnectionConnected": MessageLookupByLibrary.simpleMessage(
      "连接已激活",
    ),
    "pageHomeBodyTopConnectionConnecting": MessageLookupByLibrary.simpleMessage(
      "正在连接",
    ),
    "pageHomeBodyTopConnectionNotConnected":
        MessageLookupByLibrary.simpleMessage("连接不安全"),
    "pageHomeBodyTopParametersIpAddress": m2,
    "pageHomeBodyTopParametersIpAddressNotDetermined":
        MessageLookupByLibrary.simpleMessage("未确定"),
    "pageHomeBodyTopParametersNoConnection":
        MessageLookupByLibrary.simpleMessage("未连接"),
    "pageHomeBodyTopParametersTimerDays": m3,
    "pageHomeBodyTopParametersTimerHours": m4,
    "pageHomeBodyTopParametersTimerMinutes": m5,
    "pageHomeBodyTopParametersTimerSeconds": m6,
    "pageHomeDrawerBottom": MessageLookupByLibrary.simpleMessage("应用启动时启动系统"),
    "pageHomeDrawerCenterAccount": MessageLookupByLibrary.simpleMessage("账户"),
    "pageHomeDrawerCenterArsenal": MessageLookupByLibrary.simpleMessage("武器库"),
    "pageHomeDrawerCenterFeedback": MessageLookupByLibrary.simpleMessage("反馈"),
    "pageHomeDrawerCenterLanguage": MessageLookupByLibrary.simpleMessage("语言"),
    "pageHomeDrawerCenterNet": MessageLookupByLibrary.simpleMessage("网络参数"),
    "pageHomeDrawerCenterWallet": MessageLookupByLibrary.simpleMessage("钱包"),
    "pageHomeDrawerTop": MessageLookupByLibrary.simpleMessage("选项"),
    "pagePublishedAppBar": MessageLookupByLibrary.simpleMessage("已发布"),
    "pagePublishedBodyAction": MessageLookupByLibrary.simpleMessage("发布收益"),
    "pagePublishedBodyConnectionsGraphBlockTitle":
        MessageLookupByLibrary.simpleMessage("使用活跃度"),
    "pagePublishedBodyConnectionsGroupOwnAction": m7,
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Country":
        MessageLookupByLibrary.simpleMessage("荷兰"),
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14毫秒 / ~5小时"),
    "pagePublishedBodyConnectionsGroupOwnConnection_1_Price":
        MessageLookupByLibrary.simpleMessage("3条广告 / 29₽"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Country":
        MessageLookupByLibrary.simpleMessage("芬兰"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128毫秒 / ~3小时"),
    "pagePublishedBodyConnectionsGroupOwnConnection_2_Price":
        MessageLookupByLibrary.simpleMessage("1条广告 / 15₽"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209毫秒 / 4分钟"),
    "pagePublishedBodyConnectionsGroupOwnConnection_3_Price":
        MessageLookupByLibrary.simpleMessage("免费"),
    "pagePublishedBodyHint": MessageLookupByLibrary.simpleMessage(
      "已发布的连接将对所有平台用户开放。其使用受地区可用性、价格和连接稳定性的影响。",
    ),
    "pagePublishedBodyLiner": m8,
    "pagePublishedBodyListActionLeft": MessageLookupByLibrary.simpleMessage(
      "选择",
    ),
    "pagePublishedBodyListActionLeftActive":
        MessageLookupByLibrary.simpleMessage("取消"),
    "pagePublishedBodyListActionRight": MessageLookupByLibrary.simpleMessage(
      "全部删除",
    ),
    "pagePublishedBodyListActionRightActive": m9,
    "pagePublishedBodyStats_1_Name": MessageLookupByLibrary.simpleMessage(
      "可用：",
    ),
    "pagePublishedBodyStats_1_Value": MessageLookupByLibrary.simpleMessage(
      "8 / 17 (47%)",
    ),
    "pagePublishedBodyStats_2_Name": MessageLookupByLibrary.simpleMessage(
      "在线：",
    ),
    "pagePublishedBodyStats_2_Value": MessageLookupByLibrary.simpleMessage(
      "15 / 17 (88%)",
    ),
    "pagePublishedBodyStats_3_Name": MessageLookupByLibrary.simpleMessage(
      "地区可用性：",
    ),
    "pagePublishedBodyStats_3_Value": MessageLookupByLibrary.simpleMessage(
      "191 / 298 (64%)",
    ),
    "pagePublishedBodyStats_4_Name": MessageLookupByLibrary.simpleMessage(
      "订阅者：",
    ),
    "pagePublishedBodyStats_4_Value": MessageLookupByLibrary.simpleMessage(
      "127",
    ),
    "pagePublishedBodyStats_5_Name": MessageLookupByLibrary.simpleMessage(
      "最后更新：",
    ),
    "pagePublishedBodyStats_5_Value": MessageLookupByLibrary.simpleMessage(
      "3天前",
    ),
    "pagePublishedFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "回到顶部",
    ),
    "pagePublishedFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "返回",
    ),
    "pageResultsAppBar": MessageLookupByLibrary.simpleMessage("结果"),
    "pageResultsBodyConnectionGroupsAction": m10,
    "pageResultsBodyConnectionGroups_1_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("荷兰"),
    "pageResultsBodyConnectionGroups_1_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14毫秒 / ~5小时"),
    "pageResultsBodyConnectionGroups_1_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("3条广告 / 29₽"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("芬兰"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128毫秒 / ~3小时"),
    "pageResultsBodyConnectionGroups_1_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1条广告 / 15₽"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209毫秒 / 4分钟"),
    "pageResultsBodyConnectionGroups_1_Connection_3_Price":
        MessageLookupByLibrary.simpleMessage("免费"),
    "pageResultsBodyConnectionGroups_1_UserName":
        MessageLookupByLibrary.simpleMessage("@fenix_go"),
    "pageResultsBodyConnectionGroups_1_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("75位订阅者"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("25毫秒 / ~2小时"),
    "pageResultsBodyConnectionGroups_2_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("2条广告 / 25₽"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("101毫秒 / ~3小时"),
    "pageResultsBodyConnectionGroups_2_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1条广告 / 15₽"),
    "pageResultsBodyConnectionGroups_2_UserName":
        MessageLookupByLibrary.simpleMessage("@nyan_cat"),
    "pageResultsBodyConnectionGroups_2_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("127位订阅者"),
    "pageResultsBodyLiner": m11,
    "pageResultsBodySearchFilterOptionsVariantDefault":
        MessageLookupByLibrary.simpleMessage("无"),
    "pageResultsBodySearchFilterOptions_1":
        MessageLookupByLibrary.simpleMessage("地区"),
    "pageResultsBodySearchFilterOptions_1_Variant_1":
        MessageLookupByLibrary.simpleMessage("荷兰"),
    "pageResultsBodySearchFilterOptions_1_Variant_2":
        MessageLookupByLibrary.simpleMessage("芬兰"),
    "pageResultsBodySearchFilterOptions_1_Variant_3":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageResultsBodySearchFilterOptions_2":
        MessageLookupByLibrary.simpleMessage("延迟"),
    "pageResultsBodySearchFilterOptions_2_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 100毫秒"),
    "pageResultsBodySearchFilterOptions_2_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 500毫秒"),
    "pageResultsBodySearchFilterOptions_2_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 2500毫秒"),
    "pageResultsBodySearchFilterOptions_3":
        MessageLookupByLibrary.simpleMessage("在线时长"),
    "pageResultsBodySearchFilterOptions_3_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 1小时"),
    "pageResultsBodySearchFilterOptions_3_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 24小时"),
    "pageResultsBodySearchFilterOptions_3_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 96小时"),
    "pageResultsBodySearchFilterOptions_4":
        MessageLookupByLibrary.simpleMessage("价格"),
    "pageResultsBodySearchFilterOptions_4_Variant_1":
        MessageLookupByLibrary.simpleMessage("< 5₽"),
    "pageResultsBodySearchFilterOptions_4_Variant_2":
        MessageLookupByLibrary.simpleMessage("< 15₽"),
    "pageResultsBodySearchFilterOptions_4_Variant_3":
        MessageLookupByLibrary.simpleMessage("< 25₽"),
    "pageResultsBodySearchHint": MessageLookupByLibrary.simpleMessage("搜索"),
    "pageResultsFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "回到顶部",
    ),
    "pageResultsFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "返回",
    ),
    "pageSavedAppBar": MessageLookupByLibrary.simpleMessage("已保存"),
    "pageSavedBodyAction": MessageLookupByLibrary.simpleMessage("绕过与连接设置"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("荷兰"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("14毫秒 / ~5小时"),
    "pageSavedBodyConnectionGroups_1_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("3条广告 / 29₽"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("芬兰"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("128毫秒 / ~3小时"),
    "pageSavedBodyConnectionGroups_1_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1条广告 / 15₽"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Parameters":
        MessageLookupByLibrary.simpleMessage("209毫秒 / 4分钟"),
    "pageSavedBodyConnectionGroups_1_Connection_3_Price":
        MessageLookupByLibrary.simpleMessage("免费"),
    "pageSavedBodyConnectionGroups_1_UserName":
        MessageLookupByLibrary.simpleMessage("@fenix_go"),
    "pageSavedBodyConnectionGroups_1_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("75位订阅者"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Parameters":
        MessageLookupByLibrary.simpleMessage("25毫秒 / ~2小时"),
    "pageSavedBodyConnectionGroups_2_Connection_1_Price":
        MessageLookupByLibrary.simpleMessage("2条广告 / 25₽"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Country":
        MessageLookupByLibrary.simpleMessage("德国"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Parameters":
        MessageLookupByLibrary.simpleMessage("101毫秒 / ~3小时"),
    "pageSavedBodyConnectionGroups_2_Connection_2_Price":
        MessageLookupByLibrary.simpleMessage("1条广告 / 15₽"),
    "pageSavedBodyConnectionGroups_2_UserName":
        MessageLookupByLibrary.simpleMessage("@nyan_cat"),
    "pageSavedBodyConnectionGroups_2_UserSubscribers":
        MessageLookupByLibrary.simpleMessage("127位订阅者"),
    "pageSavedBodyHint": MessageLookupByLibrary.simpleMessage(
      "使用该平台时，服务器连接会保存在设备的本地存储中。存储内容可作为单个文件导出和导入。您也可以通过输入目标服务器信息手动配置。",
    ),
    "pageSavedBodyLiner": m12,
    "pageSavedBodyListActionLeft": MessageLookupByLibrary.simpleMessage("选择"),
    "pageSavedBodyListActionLeftActive": MessageLookupByLibrary.simpleMessage(
      "取消",
    ),
    "pageSavedBodyListActionRight": MessageLookupByLibrary.simpleMessage(
      "全部删除",
    ),
    "pageSavedBodyListActionRightActive": m13,
    "pageSavedBodyStats_1_Name": MessageLookupByLibrary.simpleMessage("可用："),
    "pageSavedBodyStats_1_Value": MessageLookupByLibrary.simpleMessage(
      "32 / 42 (76%)",
    ),
    "pageSavedBodyStats_2_Name": MessageLookupByLibrary.simpleMessage("在线："),
    "pageSavedBodyStats_2_Value": MessageLookupByLibrary.simpleMessage(
      "21 / 42 (50%)",
    ),
    "pageSavedBodyStats_3_Name": MessageLookupByLibrary.simpleMessage("最后更新："),
    "pageSavedBodyStats_3_Value": MessageLookupByLibrary.simpleMessage("3天前"),
    "pageSavedFloatingActionButton_1": MessageLookupByLibrary.simpleMessage(
      "回到顶部",
    ),
    "pageSavedFloatingActionButton_2": MessageLookupByLibrary.simpleMessage(
      "返回",
    ),
    "pageSpamAppBar": MessageLookupByLibrary.simpleMessage("邮件群发"),
    "pageSpamBodyAction": MessageLookupByLibrary.simpleMessage("群发功能设置"),
    "pageSpamBodyArsenalGraphBlockStata_1_Name":
        MessageLookupByLibrary.simpleMessage("参与者："),
    "pageSpamBodyArsenalGraphBlockStata_1_Value":
        MessageLookupByLibrary.simpleMessage("5万"),
    "pageSpamBodyArsenalGraphBlockStata_2_Name":
        MessageLookupByLibrary.simpleMessage("上一波："),
    "pageSpamBodyArsenalGraphBlockStata_2_Value":
        MessageLookupByLibrary.simpleMessage("12:00"),
    "pageSpamBodyArsenalGraphBlockStata_3_Name":
        MessageLookupByLibrary.simpleMessage("下一波："),
    "pageSpamBodyArsenalGraphBlockStata_3_Value":
        MessageLookupByLibrary.simpleMessage("21:00"),
    "pageSpamBodyArsenalGraphBlockStata_4_Name":
        MessageLookupByLibrary.simpleMessage("已发送次数："),
    "pageSpamBodyArsenalGraphBlockStata_4_Value":
        MessageLookupByLibrary.simpleMessage("448"),
    "pageSpamBodyArsenalGraphBlockTitle": MessageLookupByLibrary.simpleMessage(
      "发送活跃度",
    ),
    "pageSpamBodyHint": MessageLookupByLibrary.simpleMessage(
      "每台安装了 Linette 的设备都可以向网络审查机构（如 RKN、Yandex 等）的邮箱发送大量邮件。这是一种向当局发声并促使取消不合理限制的方式。",
    ),
    "pageWelcomeBodyBottomChangeLanguage": MessageLookupByLibrary.simpleMessage(
      "更改语言",
    ),
    "pageWelcomeBodyBottomGo": MessageLookupByLibrary.simpleMessage("开始吧！"),
    "pageWelcomeBodyCenterCarouselFunctionality":
        MessageLookupByLibrary.simpleMessage("💙 功能性 🩵"),
    "pageWelcomeBodyCenterCarouselMindfulness":
        MessageLookupByLibrary.simpleMessage("💜 审慎 🩷"),
    "pageWelcomeBodyCenterCarouselOpenness":
        MessageLookupByLibrary.simpleMessage("🧡 开放性 💛"),
    "pageWelcomeBodyTopSubtitle": MessageLookupByLibrary.simpleMessage(
      "拯救世界的计划",
    ),
    "pageWelcomeBodyTopTitle": MessageLookupByLibrary.simpleMessage(
      " Linette ",
    ),
    "pageWelcomeBodyTopTitleDot": MessageLookupByLibrary.simpleMessage("•"),
    "windowAccountDataActionLeft": MessageLookupByLibrary.simpleMessage("取消"),
    "windowAccountDataActionRight": MessageLookupByLibrary.simpleMessage("完成"),
    "windowAccountDataBodyAvaChangerHint": MessageLookupByLibrary.simpleMessage(
      "更改",
    ),
    "windowAccountDataBodyTextFieldHint": MessageLookupByLibrary.simpleMessage(
      "id",
    ),
    "windowAccountDataBodyTextFieldText": MessageLookupByLibrary.simpleMessage(
      "nyan_cat",
    ),
    "windowAccountDataTitle": MessageLookupByLibrary.simpleMessage("修改资料"),
    "windowAccountEnteredAction": MessageLookupByLibrary.simpleMessage("完成"),
    "windowAccountEnteredBodyActionsDeleteAccount":
        MessageLookupByLibrary.simpleMessage("删除账户"),
    "windowAccountEnteredBodyActionsLogOut":
        MessageLookupByLibrary.simpleMessage("退出登录"),
    "windowAccountEnteredBodyActionsPublishedConnections":
        MessageLookupByLibrary.simpleMessage("已发布的连接"),
    "windowAccountEnteredBodyActionsSavedConnections":
        MessageLookupByLibrary.simpleMessage("已保存的连接"),
    "windowAccountEnteredBodyUserName": MessageLookupByLibrary.simpleMessage(
      "@nyan_cat",
    ),
    "windowAccountEnteredBodyUserUsersNum": m14,
    "windowAccountEnteredTitle": MessageLookupByLibrary.simpleMessage("账户"),
    "windowAccountNotEnteredAction": MessageLookupByLibrary.simpleMessage(
      "下一步",
    ),
    "windowAccountNotEnteredBodyHint_1": MessageLookupByLibrary.simpleMessage(
      "或者",
    ),
    "windowAccountNotEnteredBodyHint_2": MessageLookupByLibrary.simpleMessage(
      "使用 Google 登录",
    ),
    "windowAccountNotEnteredBodyTextFieldHintLogin":
        MessageLookupByLibrary.simpleMessage("登录"),
    "windowAccountNotEnteredBodyTextFieldHintPassword":
        MessageLookupByLibrary.simpleMessage("密码"),
    "windowAccountNotEnteredBodyTitle": MessageLookupByLibrary.simpleMessage(
      "登录/注册",
    ),
    "windowAccountNotEnteredTitle": MessageLookupByLibrary.simpleMessage("账户"),
    "windowArsenalAction": MessageLookupByLibrary.simpleMessage("完成"),
    "windowArsenalBodySectionsBypassAction_1":
        MessageLookupByLibrary.simpleMessage("查看和编辑已保存的连接"),
    "windowArsenalBodySectionsBypassAction_2":
        MessageLookupByLibrary.simpleMessage("导入连接"),
    "windowArsenalBodySectionsBypassAction_3":
        MessageLookupByLibrary.simpleMessage("导出连接"),
    "windowArsenalBodySectionsBypassAction_4":
        MessageLookupByLibrary.simpleMessage("应用启动时启动系统"),
    "windowArsenalBodySectionsBypassInstruction":
        MessageLookupByLibrary.simpleMessage(
          "使用平台时，服务器连接信息会保存在设备的本地存储中。该存储可以导出或导入为单个文件。您也可以通过输入目标服务器信息手动添加配置。\n\n绕过功能会利用已保存的连接来突破网络封锁。如果没有可用的配置，您可以从平台获取新的连接。",
        ),
    "windowArsenalBodySectionsBypassTitle":
        MessageLookupByLibrary.simpleMessage("绕过"),
    "windowArsenalBodySectionsDecentralizationInstruction":
        MessageLookupByLibrary.simpleMessage(
          "在完全断网的情况下创建去中心化网络。如果您已接入此网络，且网络中的某个远程节点可以访问自由互联网，您就可以通过该节点中转流量，包括更新应用数据。",
        ),
    "windowArsenalBodySectionsDecentralizationTitle":
        MessageLookupByLibrary.simpleMessage("去中心化"),
    "windowArsenalBodySectionsExchangeInstruction":
        MessageLookupByLibrary.simpleMessage(
          "应用可以连接到分布式网络，以分享和接收绕过数据、更新及协调信息。这在平台服务器遭受攻击或仅能访问区域内网时非常有用。",
        ),
    "windowArsenalBodySectionsExchangeTitle":
        MessageLookupByLibrary.simpleMessage("数据交换"),
    "windowArsenalBodySectionsPlatformAction_1":
        MessageLookupByLibrary.simpleMessage("保存已用连接"),
    "windowArsenalBodySectionsPlatformAction_2":
        MessageLookupByLibrary.simpleMessage("移除劣质连接"),
    "windowArsenalBodySectionsPlatformAction_3":
        MessageLookupByLibrary.simpleMessage("高负载时断开与平台的连接"),
    "windowArsenalBodySectionsPlatformInstruction":
        MessageLookupByLibrary.simpleMessage(
          "服务商（开发者）在平台上发布自己的连接——免费或收费（付费或含广告）。连接并配置平台后，系统会根据连接可用性和服务商评分，将新连接保存到您的设备中。",
        ),
    "windowArsenalBodySectionsPlatformTitle":
        MessageLookupByLibrary.simpleMessage("平台"),
    "windowArsenalBodySectionsSpamAction_1_1":
        MessageLookupByLibrary.simpleMessage("邮件类型"),
    "windowArsenalBodySectionsSpamAction_1_2_1":
        MessageLookupByLibrary.simpleMessage("集体"),
    "windowArsenalBodySectionsSpamAction_1_2_2":
        MessageLookupByLibrary.simpleMessage("个人"),
    "windowArsenalBodySectionsSpamAction_2_1":
        MessageLookupByLibrary.simpleMessage("邮件内容"),
    "windowArsenalBodySectionsSpamAction_2_2_1":
        MessageLookupByLibrary.simpleMessage("信件 1"),
    "windowArsenalBodySectionsSpamAction_2_2_2":
        MessageLookupByLibrary.simpleMessage("信件 2"),
    "windowArsenalBodySectionsSpamAction_3_1":
        MessageLookupByLibrary.simpleMessage("发送方式"),
    "windowArsenalBodySectionsSpamAction_3_2_1":
        MessageLookupByLibrary.simpleMessage("同步"),
    "windowArsenalBodySectionsSpamAction_3_2_2":
        MessageLookupByLibrary.simpleMessage("随机"),
    "windowArsenalBodySectionsSpamInstruction":
        MessageLookupByLibrary.simpleMessage(
          "每台安装了 Linette 的设备都可以向网络审查机构（如 RKN、Yandex 等）发送邮件。借助平台、数据交换和去中心化机制，各设备可以协同工作并同步发送邮件（发起群发行动）。这有助于向当局传达诉求，促使取消不公正的限制措施，让数百万民众更有机会成功表达自己的意愿。\n\n邮件内容可自由更改——既可以使用集体模板，也可以自定义内容。",
        ),
    "windowArsenalBodySectionsSpamTitle": MessageLookupByLibrary.simpleMessage(
      "邮件群发",
    ),
    "windowArsenalBodyTabsBypass": MessageLookupByLibrary.simpleMessage("绕过"),
    "windowArsenalBodyTabsDecentralization":
        MessageLookupByLibrary.simpleMessage("去中心化"),
    "windowArsenalBodyTabsExchange": MessageLookupByLibrary.simpleMessage(
      "数据交换",
    ),
    "windowArsenalBodyTabsPlatform": MessageLookupByLibrary.simpleMessage("平台"),
    "windowArsenalBodyTabsSpam": MessageLookupByLibrary.simpleMessage("邮件群发"),
    "windowArsenalTitle": MessageLookupByLibrary.simpleMessage("应用程序的武器库"),
    "windowConfirmAccountDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("取消"),
    "windowConfirmAccountDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("删除 (1/2)"),
    "windowConfirmAccountDeleteBody": MessageLookupByLibrary.simpleMessage(
      "您的账户及所有数据（包括账户余额）将被永久删除。所有设备上的登录信息都将失效。",
    ),
    "windowConfirmAccountDeleteTitle": MessageLookupByLibrary.simpleMessage(
      "确认",
    ),
    "windowConfirmAccountLogOutActionLeft":
        MessageLookupByLibrary.simpleMessage("取消"),
    "windowConfirmAccountLogOutActionRight":
        MessageLookupByLibrary.simpleMessage("退出登录"),
    "windowConfirmAccountLogOutBody": MessageLookupByLibrary.simpleMessage(
      "即将退出当前账户。登录信息仍会保留在此设备上。",
    ),
    "windowConfirmAccountLogOutTitle": MessageLookupByLibrary.simpleMessage(
      "确认",
    ),
    "windowConfirmPublishedConnectionsDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("取消"),
    "windowConfirmPublishedConnectionsDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("删除"),
    "windowConfirmPublishedConnectionsDeleteBody": m15,
    "windowConfirmPublishedConnectionsDeleteTitle":
        MessageLookupByLibrary.simpleMessage("确认"),
    "windowConfirmSavedConnectionsDeleteActionLeft":
        MessageLookupByLibrary.simpleMessage("取消"),
    "windowConfirmSavedConnectionsDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("删除"),
    "windowConfirmSavedConnectionsDeleteBody": m16,
    "windowConfirmSavedConnectionsDeleteTitle":
        MessageLookupByLibrary.simpleMessage("确认"),
    "windowEnsureAccountDeleteActionLeft": MessageLookupByLibrary.simpleMessage(
      "取消",
    ),
    "windowEnsureAccountDeleteActionRight":
        MessageLookupByLibrary.simpleMessage("确认删除"),
    "windowEnsureAccountDeleteBody": MessageLookupByLibrary.simpleMessage(
      "您确定要永久删除您的账户吗？",
    ),
    "windowEnsureAccountDeleteTitle": MessageLookupByLibrary.simpleMessage(
      "确认",
    ),
    "windowFeedbackAction": MessageLookupByLibrary.simpleMessage("确定"),
    "windowFeedbackBody_1": MessageLookupByLibrary.simpleMessage("服务新闻发布在"),
    "windowFeedbackBody_2": MessageLookupByLibrary.simpleMessage(
      "官方 Telegram 频道",
    ),
    "windowFeedbackBody_2_Link": MessageLookupByLibrary.simpleMessage(
      "https://t.me/LinetteTelegramChannel",
    ),
    "windowFeedbackBody_3": MessageLookupByLibrary.simpleMessage("。"),
    "windowFeedbackTitle": MessageLookupByLibrary.simpleMessage("反馈"),
    "windowHintAction": MessageLookupByLibrary.simpleMessage("确定"),
    "windowHintBody": MessageLookupByLibrary.simpleMessage(
      "如果您在访问远程资源时遇到问题，或者想在非安全网络中保护个人数据的隐私，一个可靠的VPN连接可能是解决方案之一。\n\nVPN（虚拟专用网络）是一种用于创建安全虚拟通信信道的网络间通信技术。加密的流量数据通过加密方法得到保护，因此攻击者在拦截后解密这些数据将需要数百万年甚至数亿年。\n\n除了VPN，还有许多其他方法可以在网上保护自己，例如网络代理或更改IP地址。几乎每种方法都共享VPN的工作原理，并且还有一系列单独的通信协议，针对特定场景（企业、个人解决方案或其他特定领域）进行了优化。\n\n尽管功能广泛，但这些技术基于简单的数学原理，实现起来并不复杂。如果您愿意，您可以部署自己的VPN服务器或设置私有代理——这是保持对您数据的控制和隐私的最佳方式。\n\n如果您深入学习网络安全和编程基础，您也能成为自己的网络提供商——Linette 正是这样的服务。\n\n请记住：没有人能够物理上感知信息，但任何人都可以根据这些信息实现任何想法。",
    ),
    "windowHintTitle": MessageLookupByLibrary.simpleMessage("此应用程序的目的是什么？"),
    "windowLanguageAction": MessageLookupByLibrary.simpleMessage("完成"),
    "windowLanguageBodyChinese": MessageLookupByLibrary.simpleMessage("中文"),
    "windowLanguageBodyChineseNative": MessageLookupByLibrary.simpleMessage(
      "中文",
    ),
    "windowLanguageBodyEnglish": MessageLookupByLibrary.simpleMessage("英语"),
    "windowLanguageBodyEnglishNative": MessageLookupByLibrary.simpleMessage(
      "English",
    ),
    "windowLanguageBodyRussian": MessageLookupByLibrary.simpleMessage("俄语"),
    "windowLanguageBodyRussianNative": MessageLookupByLibrary.simpleMessage(
      "Русский",
    ),
    "windowLanguageTitle": MessageLookupByLibrary.simpleMessage("应用程序语言"),
    "windowNetAction": MessageLookupByLibrary.simpleMessage("确定"),
    "windowNetBodyParametersBlock_1_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("活动连接："),
    "windowNetBodyParametersBlock_1_Parameter_1_Value":
        MessageLookupByLibrary.simpleMessage("Wi-Fi"),
    "windowNetBodyParametersBlock_1_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("移动网络："),
    "windowNetBodyParametersBlock_1_Parameter_2_Value":
        MessageLookupByLibrary.simpleMessage("4G"),
    "windowNetBodyParametersBlock_1_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("电信运营商："),
    "windowNetBodyParametersBlock_1_Parameter_3_Value":
        MessageLookupByLibrary.simpleMessage("MegaFon"),
    "windowNetBodyParametersBlock_1_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("互联网接入："),
    "windowNetBodyParametersBlock_1_Parameter_4_Value":
        MessageLookupByLibrary.simpleMessage("可访问"),
    "windowNetBodyParametersBlock_1_Title":
        MessageLookupByLibrary.simpleMessage("连接状态"),
    "windowNetBodyParametersBlock_2_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("SSID："),
    "windowNetBodyParametersBlock_2_Parameter_1_Value":
        MessageLookupByLibrary.simpleMessage("TP-Link_S25"),
    "windowNetBodyParametersBlock_2_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("BSSID："),
    "windowNetBodyParametersBlock_2_Parameter_2_Value":
        MessageLookupByLibrary.simpleMessage("98:BD:80:84:D5:D2"),
    "windowNetBodyParametersBlock_2_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("频率范围："),
    "windowNetBodyParametersBlock_2_Parameter_3_Value":
        MessageLookupByLibrary.simpleMessage("2.4 GHz"),
    "windowNetBodyParametersBlock_2_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("信道编号："),
    "windowNetBodyParametersBlock_2_Parameter_4_Value":
        MessageLookupByLibrary.simpleMessage("11"),
    "windowNetBodyParametersBlock_2_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("RSSI："),
    "windowNetBodyParametersBlock_2_Parameter_5_Value":
        MessageLookupByLibrary.simpleMessage("-45 dBm"),
    "windowNetBodyParametersBlock_2_Parameter_6_Stata":
        MessageLookupByLibrary.simpleMessage("连接速度："),
    "windowNetBodyParametersBlock_2_Parameter_6_Value":
        MessageLookupByLibrary.simpleMessage("150 Mbps"),
    "windowNetBodyParametersBlock_2_Title":
        MessageLookupByLibrary.simpleMessage("Wi-Fi 网络设置"),
    "windowNetBodyParametersBlock_3_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("本地 IPv4 地址："),
    "windowNetBodyParametersBlock_3_Parameter_1_Value":
        MessageLookupByLibrary.simpleMessage("192.168.1.45"),
    "windowNetBodyParametersBlock_3_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("本地 IPv6 地址："),
    "windowNetBodyParametersBlock_3_Parameter_2_Value":
        MessageLookupByLibrary.simpleMessage("-"),
    "windowNetBodyParametersBlock_3_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("外部IP地址："),
    "windowNetBodyParametersBlock_3_Parameter_3_Value":
        MessageLookupByLibrary.simpleMessage("43.38.6.38"),
    "windowNetBodyParametersBlock_3_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("子网掩码："),
    "windowNetBodyParametersBlock_3_Parameter_4_Value":
        MessageLookupByLibrary.simpleMessage("255.255.255.0"),
    "windowNetBodyParametersBlock_3_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("默认网关："),
    "windowNetBodyParametersBlock_3_Parameter_5_Value":
        MessageLookupByLibrary.simpleMessage("192.168.1.1"),
    "windowNetBodyParametersBlock_3_Parameter_6_Stata":
        MessageLookupByLibrary.simpleMessage("通信接口："),
    "windowNetBodyParametersBlock_3_Parameter_6_Value":
        MessageLookupByLibrary.simpleMessage("wlan0"),
    "windowNetBodyParametersBlock_3_Title":
        MessageLookupByLibrary.simpleMessage("IP地址和路由"),
    "windowNetBodyParametersBlock_4_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("DNS服务器："),
    "windowNetBodyParametersBlock_4_Parameter_1_Value":
        MessageLookupByLibrary.simpleMessage("8.8.8.8, 1.1.1.1"),
    "windowNetBodyParametersBlock_4_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("私有DNS状态："),
    "windowNetBodyParametersBlock_4_Parameter_2_Value":
        MessageLookupByLibrary.simpleMessage("DoT 已启用"),
    "windowNetBodyParametersBlock_4_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("DNS提供商："),
    "windowNetBodyParametersBlock_4_Parameter_3_Value":
        MessageLookupByLibrary.simpleMessage("Google DNS"),
    "windowNetBodyParametersBlock_4_Title":
        MessageLookupByLibrary.simpleMessage("域名系统"),
    "windowNetBodyParametersBlock_5_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("VPN连接状态："),
    "windowNetBodyParametersBlock_5_Parameter_1_Value":
        MessageLookupByLibrary.simpleMessage("已启用"),
    "windowNetBodyParametersBlock_5_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("VPN接口名称："),
    "windowNetBodyParametersBlock_5_Parameter_2_Value":
        MessageLookupByLibrary.simpleMessage("tun0"),
    "windowNetBodyParametersBlock_5_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("系统代理："),
    "windowNetBodyParametersBlock_5_Parameter_3_Value":
        MessageLookupByLibrary.simpleMessage("-"),
    "windowNetBodyParametersBlock_5_Parameter_4_Stata":
        MessageLookupByLibrary.simpleMessage("地点："),
    "windowNetBodyParametersBlock_5_Parameter_4_Value":
        MessageLookupByLibrary.simpleMessage("俄罗斯，莫斯科"),
    "windowNetBodyParametersBlock_5_Parameter_5_Stata":
        MessageLookupByLibrary.simpleMessage("IP地址类型："),
    "windowNetBodyParametersBlock_5_Parameter_5_Value":
        MessageLookupByLibrary.simpleMessage("VPN"),
    "windowNetBodyParametersBlock_5_Title":
        MessageLookupByLibrary.simpleMessage("绕过与限制控制"),
    "windowNetBodyParametersBlock_6_Parameter_1_Stata":
        MessageLookupByLibrary.simpleMessage("Ping："),
    "windowNetBodyParametersBlock_6_Parameter_1_Value":
        MessageLookupByLibrary.simpleMessage("10毫秒"),
    "windowNetBodyParametersBlock_6_Parameter_2_Stata":
        MessageLookupByLibrary.simpleMessage("丢包："),
    "windowNetBodyParametersBlock_6_Parameter_2_Value":
        MessageLookupByLibrary.simpleMessage("5%"),
    "windowNetBodyParametersBlock_6_Parameter_3_Stata":
        MessageLookupByLibrary.simpleMessage("MTU："),
    "windowNetBodyParametersBlock_6_Parameter_3_Value":
        MessageLookupByLibrary.simpleMessage("1500"),
    "windowNetBodyParametersBlock_6_Title":
        MessageLookupByLibrary.simpleMessage("网络质量指标"),
    "windowNetTitle": MessageLookupByLibrary.simpleMessage("网络参数"),
    "windowNoConnectionAction": MessageLookupByLibrary.simpleMessage("确定"),
    "windowNoConnectionBody": MessageLookupByLibrary.simpleMessage(
      "请通过移动网络、Wi-Fi 或以太网接入互联网。",
    ),
    "windowNoConnectionBodyOnAutomaticConnection":
        MessageLookupByLibrary.simpleMessage("自动启动失败。请通过移动网络、Wi-Fi 或以太网接入互联网。"),
    "windowNoConnectionTitle": MessageLookupByLibrary.simpleMessage("未连接"),
    "windowPublicationActionLeft": MessageLookupByLibrary.simpleMessage("取消"),
    "windowPublicationActionRight": MessageLookupByLibrary.simpleMessage("发布"),
    "windowPublicationBodyAction_1_1": MessageLookupByLibrary.simpleMessage(
      "导入连接",
    ),
    "windowPublicationBodyAction_1_2": MessageLookupByLibrary.simpleMessage(
      "连接类型",
    ),
    "windowPublicationBodyAction_1_2_1": MessageLookupByLibrary.simpleMessage(
      "VPN | OpenVPN",
    ),
    "windowPublicationBodyAction_1_2_2": MessageLookupByLibrary.simpleMessage(
      "VPN | VLESS",
    ),
    "windowPublicationBodyAction_1_3": MessageLookupByLibrary.simpleMessage(
      "地区",
    ),
    "windowPublicationBodyAction_1_3_1": MessageLookupByLibrary.simpleMessage(
      "荷兰",
    ),
    "windowPublicationBodyAction_1_3_2": MessageLookupByLibrary.simpleMessage(
      "芬兰",
    ),
    "windowPublicationBodyAction_1_3_3": MessageLookupByLibrary.simpleMessage(
      "德国",
    ),
    "windowPublicationBodyAction_2_1": MessageLookupByLibrary.simpleMessage(
      "广告",
    ),
    "windowPublicationBodyAction_2_1_1": MessageLookupByLibrary.simpleMessage(
      "1次 / 天",
    ),
    "windowPublicationBodyAction_2_1_2": MessageLookupByLibrary.simpleMessage(
      "2次 / 天",
    ),
    "windowPublicationBodyAction_2_1_3": MessageLookupByLibrary.simpleMessage(
      "3次 / 天",
    ),
    "windowPublicationBodyAction_2_2": MessageLookupByLibrary.simpleMessage(
      "资金",
    ),
    "windowPublicationBodyAction_2_2_1": MessageLookupByLibrary.simpleMessage(
      "10₽ / 天",
    ),
    "windowPublicationBodyAction_2_2_2": MessageLookupByLibrary.simpleMessage(
      "25₽ / 天",
    ),
    "windowPublicationBodyAction_2_2_3": MessageLookupByLibrary.simpleMessage(
      "50₽ / 天",
    ),
    "windowPublicationBodyTextFieldHint": MessageLookupByLibrary.simpleMessage(
      "密钥",
    ),
    "windowPublicationBodyTitle_1": MessageLookupByLibrary.simpleMessage("添加"),
    "windowPublicationBodyTitle_2": MessageLookupByLibrary.simpleMessage("价格"),
    "windowPublicationTitle": MessageLookupByLibrary.simpleMessage("发布"),
    "windowWalletAction": MessageLookupByLibrary.simpleMessage("完成"),
    "windowWalletBalanceActionAccumulate": MessageLookupByLibrary.simpleMessage(
      "累积广告",
    ),
    "windowWalletBalanceActionTopUp": MessageLookupByLibrary.simpleMessage(
      "充值",
    ),
    "windowWalletBalanceTableBottomAmount":
        MessageLookupByLibrary.simpleMessage("⏳ ~3天"),
    "windowWalletBalanceTableBottomDescription":
        MessageLookupByLibrary.simpleMessage("可用时长"),
    "windowWalletBalanceTableTopLeftAmount":
        MessageLookupByLibrary.simpleMessage("💵 150 ₽"),
    "windowWalletBalanceTableTopLeftDescription":
        MessageLookupByLibrary.simpleMessage("资金"),
    "windowWalletBalanceTableTopRightAmount":
        MessageLookupByLibrary.simpleMessage("📢 3"),
    "windowWalletBalanceTableTopRightDescription":
        MessageLookupByLibrary.simpleMessage("广告"),
    "windowWalletBalanceTitle": MessageLookupByLibrary.simpleMessage("余额"),
    "windowWalletIncomeActionWithdraw": MessageLookupByLibrary.simpleMessage(
      "提现",
    ),
    "windowWalletIncomeTableTopLeftAmount":
        MessageLookupByLibrary.simpleMessage("💵 7558 ₽"),
    "windowWalletIncomeTableTopLeftDescription":
        MessageLookupByLibrary.simpleMessage("累计收益"),
    "windowWalletIncomeTableTopRightAmount":
        MessageLookupByLibrary.simpleMessage("💵 ~109 ₽"),
    "windowWalletIncomeTableTopRightDescription":
        MessageLookupByLibrary.simpleMessage("每日"),
    "windowWalletIncomeTitle": MessageLookupByLibrary.simpleMessage("收益"),
    "windowWalletTitle": MessageLookupByLibrary.simpleMessage("钱包"),
  };
}
