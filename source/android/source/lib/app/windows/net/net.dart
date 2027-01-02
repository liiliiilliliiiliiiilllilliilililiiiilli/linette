// Net window

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/ipaddress/ipaddress.dart';
import 'package:linette/app/providers/ipgeoposition/ipgeoposition.dart';
import 'package:linette/app/providers/linkproperties/linkproperties.dart';
import 'package:linette/app/providers/network/network.dart';
import 'package:linette/app/providers/networkdetails/networkdetails.dart';
import 'package:linette/app/providers/networkquality/networkquality.dart';
import 'package:linette/app/providers/telephonyinfo/telephonyinfo.dart';
import 'package:linette/app/providers/wifiinfo/wifiinfo.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/models/type/type.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/transitionactivity/transitionactivity.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';
import 'widgets/actionslot/actionslot.dart';
import 'widgets/parametersblock/parametersblock.dart';
import 'widgets/parametersblock/widgets/parameter/parameter.dart';
import 'widgets/parametersblock/widgets/title/title.dart';



class NetWindow extends HookConsumerWidget {

  const NetWindow ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final NetworkDetails details = ref.watch(networkDetailsProvider).valueOrNull ?? const NetworkDetails ();

    final LinkProperties link = ref.watch(linkPropertiesProvider (details.localInterfaceName)).valueOrNull ?? const LinkProperties ();

    final String? publicAddress = ref.watch(ipAddressProvider (IpAddressScope.public)).valueOrNull;

    final AsyncValue <List <ConnectivityResult>> connectivityState = ref.watch (connectivityProvider);

    final AsyncValue <bool> networkState = ref.watch (networkProvider);

    final AsyncValue <WifiInfo> wifiState = ref.watch (wifiInfoProvider);

    final AsyncValue <TelephonyInfo> telephonyState = ref.watch (telephonyInfoProvider);

    final bool isVpnActive = ref.watch (connectionProvider.select ((s) => (s == ConnectionStatus.connected)));

    final AsyncValue <NetworkQuality> qualityState = ref.watch (networkQualityProvider);

    final IpGeoposition geoposition = ref.watch(ipGeopositionProvider).valueOrNull ?? const IpGeoposition ();


    final bool hasInternet = networkState.valueOrNull ?? true;

    final WifiInfo wifi = wifiState.valueOrNull ?? const WifiInfo ();

    final List <ConnectivityResult> connectivity = connectivityState.valueOrNull ?? const [];

    final TelephonyInfo telephony = telephonyState.valueOrNull ?? const TelephonyInfo ();

    final NetworkQuality quality = qualityState.valueOrNull ?? const NetworkQuality ();

    final bool isQualityMeasuring = qualityState.isLoading;


    final bool isReady = (connectivityState.hasValue && networkState.hasValue && wifiState.hasValue && telephonyState.hasValue);


    useOnAppLifecycleStateChange ((AppLifecycleState? previous, AppLifecycleState current) {

      if (current == AppLifecycleState.resumed) {

        ref.invalidate (wifiInfoProvider);

        ref.invalidate (telephonyInfoProvider);

        ref.invalidate (networkQualityProvider);

      }

    });


    final String unknown = context.texts.windowNetValueUnknown;


    String orUnknown (String? value) {

      return ((value != null) && value.isNotEmpty)
        ? value
        : unknown;

    }


    final bool isWifi = connectivity.contains (ConnectivityResult.wifi);


    final String connectionType;


    if (isWifi) {

      connectionType = context.texts.windowNetConnectionTypeWifi;

    }

    else if (connectivity.contains (ConnectivityResult.mobile)) {

      connectionType = context.texts.windowNetConnectionTypeMobile;

    }

    else if (connectivity.contains (ConnectivityResult.ethernet)) {

      connectionType = context.texts.windowNetConnectionTypeEthernet;

    }

    else if (connectivity.contains (ConnectivityResult.vpn)) {

      connectionType = context.texts.windowNetConnectionTypeVpn;

    }

    else if (connectivity.isEmpty || connectivity.contains (ConnectivityResult.none)) {

      connectionType = context.texts.windowNetConnectionTypeNone;

    }

    else {

      connectionType = context.texts.windowNetConnectionTypeOther;

    }


    final String mobileGeneration = orUnknown (telephony.generation);

    final String carrierName = orUnknown (telephony.carrierName);

    final bool telephonyNeedsPermission = (telephony.simPresent && !telephony.permissionGranted);


    final String measuring = context.texts.windowNetQualityMeasuring;


    final String pingValue = isQualityMeasuring
      ? measuring
      : (quality.pingValue != null)
        ? context.texts.windowNetPing (quality.pingValue!)
        : unknown;


    final String packetLossValue = isQualityMeasuring
      ? measuring
      : (quality.packetLossValue != null)
        ? context.texts.windowNetPacketLoss (quality.packetLossValue!)
        : unknown;


    void onPressQualityRefresh () {

      if (isQualityMeasuring) {

        return;

      }


      ref.invalidate (networkQualityProvider);

    }


    void onPressTelephonyAccess () async {

      await requestPhonePermission ();


      ref.invalidate (telephonyInfoProvider);

    }


    final bool wifiNeedsPermission = (isWifi && !wifi.permissionGranted);

    final bool wifiNeedsLocation = (isWifi && wifi.permissionGranted && !wifi.locationEnabled);


    final String wifiBand = (wifi.band != null)
      ? context.texts.windowNetWifiBand (wifi.band!)
      : unknown;

    final String wifiChannel = orUnknown (wifi.channel?.toString ());

    final String wifiRssi = (wifi.rssi != null)
      ? context.texts.windowNetWifiRssi (wifi.rssi!)
      : unknown;

    final String wifiLinkSpeed = (wifi.linkSpeed != null)
      ? context.texts.windowNetWifiLinkSpeed (wifi.linkSpeed!)
      : unknown;


    void onPressWifiAccess () async {

      if (wifiNeedsPermission) {

        await requestWifiPermission ();

      }

      else {

        await openLocationSettings ();

      }


      ref.invalidate (wifiInfoProvider);

    }


    final String dnsServers = link.dnsServers.isEmpty
      ? unknown
      : link.dnsServers.join (', ');


    final String privateDnsStatus;


    if (link.privateDnsActive == null) {

      privateDnsStatus = unknown;

    }

    else if (link.privateDnsActive == false) {

      privateDnsStatus = context.texts.windowNetPrivateDnsOff;

    }

    else if (link.privateDnsServerName != null) {

      privateDnsStatus = context.texts.windowNetPrivateDnsStrict;

    }

    else {

      privateDnsStatus = context.texts.windowNetPrivateDnsAuto;

    }


    final String dnsProvider;


    if (link.privateDnsServerName != null) {

      dnsProvider = link.privateDnsServerName!;

    }

    else if (link.privateDnsActive == true) {

      dnsProvider = context.texts.windowNetDnsProviderAuto;

    }

    else {

      dnsProvider = unknown;

    }


    final String systemProxy = (link.proxyHost != null)
      ? '${link.proxyHost}:${link.proxyPort ?? 80}'
      : context.texts.windowNetProxyNone;


    final String location;


    if ((geoposition.city != null) && (geoposition.country != null)) {

      location = context.texts.windowNetLocation (geoposition.city!, geoposition.country!);

    }

    else {

      location = orUnknown (geoposition.city ?? geoposition.country);

    }


    final String ipType;


    if (isVpnActive) {

      ipType = context.texts.windowNetIpTypeVpn;

    }

    else if (geoposition.isTor == true) {

      ipType = context.texts.windowNetIpTypeTor;

    }

    else if (geoposition.isVpn == true) {

      ipType = context.texts.windowNetIpTypeVpn;

    }

    else if (geoposition.isProxy == true) {

      ipType = context.texts.windowNetIpTypeProxy;

    }

    else if (geoposition.isDatacenter == true) {

      ipType = context.texts.windowNetIpTypeDatacenter;

    }

    else if ((geoposition.isMobile == true) || connectivity.contains (ConnectivityResult.mobile)) {

      ipType = context.texts.windowNetIpTypeMobile;

    }

    else if (geoposition.hasLocation) {

      ipType = context.texts.windowNetIpTypeRegular;

    }

    else {

      ipType = unknown;

    }


    void actionRightOnPress () {

      context.methods.freeze (ref);

      context.methods.navigateBack (context);

    }


    return (

      Window (
        width: 340,
        isExpanded: true,
        title: context.texts.windowNetTitle,
        body: AnimatedSwitcher (
          duration: const Duration (
            milliseconds: 250
          ),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: (isReady) ? (
            SingleChildScrollView (
              key: const ValueKey (true),
              padding: const EdgeInsets.symmetric (
                horizontal: 20,
                vertical: 14
              ),
              child: Column (
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8 * 3,
                children: [
                  Column (
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ParametersBlock (
                        title: TitleComponent (context.texts.windowNetBodyParametersBlock_1_Title),
                        parameters: [
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_1_Parameter_1_Stata,
                            value: connectionType
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_1_Parameter_2_Stata,
                            value: mobileGeneration
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_1_Parameter_3_Stata,
                            value: carrierName
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_1_Parameter_4_Stata,
                            value: hasInternet
                              ? context.texts.windowNetInternetAvailable
                              : context.texts.windowNetInternetUnavailable
                          )
                        ]
                      ),
                      ActionSlot (
                        isVisible: telephonyNeedsPermission,
                        child: ActionComponent (
                          context.texts.windowNetTelephonyPermissionAction,
                          type: ActionType.regular,
                          onPress: onPressTelephonyAccess,
                          activity: const TransitionActivity ()
                        )
                      )
                    ]
                  ),
                  Column (
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ParametersBlock (
                        darkened: !isWifi,
                        title: TitleComponent (context.texts.windowNetBodyParametersBlock_2_Title),
                        parameters: [
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_2_Parameter_1_Stata,
                            value: orUnknown (wifi.ssid)
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_2_Parameter_2_Stata,
                            value: orUnknown (wifi.bssid)
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_2_Parameter_3_Stata,
                            value: wifiBand
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_2_Parameter_4_Stata,
                            value: wifiChannel
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_2_Parameter_5_Stata,
                            value: wifiRssi
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_2_Parameter_6_Stata,
                            value: wifiLinkSpeed
                          )
                        ]
                      ),
                      ActionSlot (
                        isVisible: (wifiNeedsPermission || wifiNeedsLocation),
                        child: ActionComponent (
                          wifiNeedsPermission
                            ? context.texts.windowNetWifiPermissionAction
                            : context.texts.windowNetWifiLocationAction,
                          type: ActionType.regular,
                          onPress: onPressWifiAccess,
                          activity: const TransitionActivity ()
                        )
                      )
                    ]
                  ),
                  ParametersBlock (
                    title: TitleComponent (context.texts.windowNetBodyParametersBlock_3_Title),
                    parameters: [
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_3_Parameter_1_Stata,
                        value: orUnknown (details.localIPv4)
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_3_Parameter_2_Stata,
                        value: orUnknown (details.localIPv6)
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_3_Parameter_3_Stata,
                        value: orUnknown (publicAddress)
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_3_Parameter_4_Stata,
                        value: orUnknown (link.subnetMask)
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_3_Parameter_5_Stata,
                        value: orUnknown (link.gatewayIPv4)
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_3_Parameter_6_Stata,
                        value: orUnknown (details.localInterfaceName)
                      )
                    ]
                  ),
                  ParametersBlock (
                    title: TitleComponent (context.texts.windowNetBodyParametersBlock_4_Title),
                    parameters: [
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_4_Parameter_1_Stata,
                        value: dnsServers
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_4_Parameter_2_Stata,
                        value: privateDnsStatus
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_4_Parameter_3_Stata,
                        value: dnsProvider
                      )
                    ]
                  ),
                  ParametersBlock (
                    title: TitleComponent (context.texts.windowNetBodyParametersBlock_5_Title),
                    parameters: [
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_5_Parameter_1_Stata,
                        value: isVpnActive
                          ? context.texts.windowNetVpnActive
                          : context.texts.windowNetVpnInactive
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_5_Parameter_2_Stata,
                        value: orUnknown (details.vpnInterfaceName)
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_5_Parameter_3_Stata,
                        value: systemProxy
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_5_Parameter_4_Stata,
                        value: location
                      ),
                      ParameterComponent (
                        stata: context.texts.windowNetBodyParametersBlock_5_Parameter_5_Stata,
                        value: ipType
                      )
                    ]
                  ),
                  Column (
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ParametersBlock (
                        title: TitleComponent (context.texts.windowNetBodyParametersBlock_6_Title),
                        parameters: [
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_6_Parameter_1_Stata,
                            value: pingValue
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_6_Parameter_2_Stata,
                            value: packetLossValue
                          ),
                          ParameterComponent (
                            stata: context.texts.windowNetBodyParametersBlock_6_Parameter_3_Stata,
                            value: orUnknown (link.mtu?.toString ())
                          )
                        ]
                      ),
                      ActionSlot (
                        isVisible: hasInternet,
                        child: ActionComponent (
                          context.texts.windowNetQualityRefreshAction,
                          type: ActionType.regular,
                          onPress: onPressQualityRefresh,
                          activity: const TransitionActivity ()
                        )
                      )
                    ]
                  )
                ]
              )
            )
          ) : (
            const SizedBox.shrink (
              key: ValueKey (false)
            )
          )
        ),
        actionRight: ActionModel (
          context.texts.windowNetAction,
          type: ActionTypeModel.regular,
          onPress: actionRightOnPress
        )
      )

    );

  }

}