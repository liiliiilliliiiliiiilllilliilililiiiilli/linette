// Results page - Body - Main

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/main/wigets/connectionsgroups/connectionsgroups.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/main/wigets/connectionsgroups/widgets/connectionsgroup/connectionsgroup.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/main/wigets/connectionsgroups/widgets/connectionsgroup/widgets/connection/connection.dart';
import 'wigets/connectionsgroups/widgets/connectionsgroup/widgets/connection/widgets/stats/models/quality/quality.dart';



class MainComponent extends HookConsumerWidget {

  final ScrollController scrollController;


  const MainComponent ({
    super.key,
    required this.scrollController
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    return (

      ConnectionGroups (
        scrollController: scrollController,
        groups: [
          ConnectionsGroup (
            userAva: context.icons.connectionsGroup_1_Ava,
            userName: context.texts.pageResultsBodyConnectionGroups_1_UserName,
            userSubscribers: context.texts.pageResultsBodyConnectionGroups_1_UserSubscribers,
            connections: [
              Connection (
                flag: context.icons.connectionFlagNetherlands,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_1_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_1_Parameters,
                firstParameterQuality: Quality.good,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_1_Price
              ),
              Connection (
                flag: context.icons.connectionFlagFinland,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_2_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_2_Parameters,
                firstParameterQuality: Quality.good,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_2_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_1_Connection_3_Price
              )
            ]
          ),
          ConnectionsGroup (
            userAva: context.icons.connectionsGroup_2_Ava,
            userName: context.texts.pageResultsBodyConnectionGroups_2_UserName,
            userSubscribers: context.texts.pageResultsBodyConnectionGroups_2_UserSubscribers,
            connections: [
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_1_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_1_Parameters,
                firstParameterQuality: Quality.good,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_1_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_2_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_2_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_2_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Parameters,
                firstParameterQuality: Quality.bad,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Parameters,
                firstParameterQuality: Quality.bad,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Parameters,
                firstParameterQuality: Quality.bad,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Price
              )
            ]
          ),
          ConnectionsGroup (
            userAva: context.icons.connectionsGroup_2_Ava,
            userName: context.texts.pageResultsBodyConnectionGroups_2_UserName,
            userSubscribers: context.texts.pageResultsBodyConnectionGroups_2_UserSubscribers,
            connections: [
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_1_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_1_Parameters,
                firstParameterQuality: Quality.good,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_1_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_2_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_2_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_2_Price
              ),
              Connection (
                flag: context.icons.connectionFlagGermany,
                country: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Country,
                parameters: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Parameters,
                firstParameterQuality: Quality.bad,
                price: context.texts.pageResultsBodyConnectionGroups_2_Connection_3_Price
              )
            ]
          )
        ]
      )

    );

  }

}