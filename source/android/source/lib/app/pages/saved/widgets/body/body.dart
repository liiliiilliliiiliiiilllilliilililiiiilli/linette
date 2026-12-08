// Saved page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'package:linette/app/widgets/connectionsgroups/connectionsgroups.dart';
import 'package:linette/app/widgets/connectionsgroups/widgets/connectionsgroup/connectionsgroup.dart';
import 'package:linette/app/widgets/connectionsgroups/widgets/connectionsgroup/widgets/connection/connection.dart';
import 'package:linette/app/widgets/connectionsgroups/widgets/connectionsgroup/widgets/connection/widgets/stats/models/quality/quality.dart';
import 'widgets/headerscrolling/headerscrolling.dart';
import 'widgets/headerpinned/headerpinned.dart';



class BodyComponent extends StatelessWidget {

  final ScrollController scrollController;


  const BodyComponent ({
    super.key,
    required this.scrollController
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: Container (
          color: context.colors.bodyBack,
          child: ConnectionsGroups (
            scrollController: scrollController,
            headerScrolling: const HeaderScrolling (),
            headerPinned: const HeaderPinned (),
            groups: [
              ConnectionsGroup (
                userAva: context.icons.connectionsGroup_1_Ava,
                userName: context.texts.pageSavedBodyConnectionGroups_1_UserName,
                userSubscribers: context.texts.pageSavedBodyConnectionGroups_1_UserSubscribers,
                connections: [
                  Connection (
                    flag: context.icons.connectionFlagNetherlands,
                    country: context.texts.pageSavedBodyConnectionGroups_1_Connection_1_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_1_Connection_1_Parameters,
                    firstParameterQuality: Quality.medium,
                    price: context.texts.pageSavedBodyConnectionGroups_1_Connection_1_Price
                  ),
                  Connection (
                    flag: context.icons.connectionFlagFinland,
                    country: context.texts.pageSavedBodyConnectionGroups_1_Connection_2_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_1_Connection_2_Parameters,
                    firstParameterQuality: Quality.good,
                    price: context.texts.pageSavedBodyConnectionGroups_1_Connection_2_Price
                  ),
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_1_Connection_3_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_1_Connection_3_Parameters,
                    firstParameterQuality: Quality.medium,
                    price: context.texts.pageSavedBodyConnectionGroups_1_Connection_3_Price
                  )
                ]
              ),
              ConnectionsGroup (
                userAva: context.icons.connectionsGroup_2_Ava,
                userName: context.texts.pageSavedBodyConnectionGroups_2_UserName,
                userSubscribers: context.texts.pageSavedBodyConnectionGroups_2_UserSubscribers,
                connections: [
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Parameters,
                    firstParameterQuality: Quality.good,
                    price: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Price
                  ),
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Parameters,
                    firstParameterQuality: Quality.bad,
                    price: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Price
                  )
                ]
              ),
              ConnectionsGroup (
                userAva: context.icons.connectionsGroup_2_Ava,
                userName: context.texts.pageSavedBodyConnectionGroups_2_UserName,
                userSubscribers: context.texts.pageSavedBodyConnectionGroups_2_UserSubscribers,
                connections: [
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Parameters,
                    firstParameterQuality: Quality.good,
                    price: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Price
                  ),
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Parameters,
                    firstParameterQuality: Quality.bad,
                    price: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Price
                  )
                ]
              ),
              ConnectionsGroup (
                userAva: context.icons.connectionsGroup_2_Ava,
                userName: context.texts.pageSavedBodyConnectionGroups_2_UserName,
                userSubscribers: context.texts.pageSavedBodyConnectionGroups_2_UserSubscribers,
                connections: [
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Parameters,
                    firstParameterQuality: Quality.good,
                    price: context.texts.pageSavedBodyConnectionGroups_2_Connection_1_Price
                  ),
                  Connection (
                    flag: context.icons.connectionFlagGermany,
                    country: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Country,
                    parameters: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Parameters,
                    firstParameterQuality: Quality.bad,
                    price: context.texts.pageSavedBodyConnectionGroups_2_Connection_3_Price
                  )
                ]
              )
            ]
          )
        )
      )

    );

  }

}