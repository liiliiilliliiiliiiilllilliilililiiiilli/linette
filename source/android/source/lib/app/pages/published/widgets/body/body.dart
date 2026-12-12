// Published page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/connectionsgroupown/connectionsgroupown.dart';
import 'package:linette/app/widgets/connectionsgroupown/widgets/connection/connection.dart';
import 'package:linette/app/widgets/connectionsgroupown/widgets/connection/widgets/stats/models/quality/quality.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/headerpinned/headerpinned.dart';
import 'widgets/headerscrolling/headerscrolling.dart';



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
          child: ConnectionsGroupOwn (
            isChooseEnabled: true,
            scrollController: scrollController,
            headerScrolling: const HeaderScrolling (),
            headerPinned: const HeaderPinned (),
            connections: [
              Connection (
                flag: context.icons.connectionFlagNetherlands,
                country: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_1_Country,
                parameters: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_1_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_1_Price
              ),
              Connection (
                flag: context.icons.connectionFlagNetherlands,
                country: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_2_Country,
                parameters: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_2_Parameters,
                firstParameterQuality: Quality.medium,
                price: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_2_Price
              ),
              Connection (
                flag: context.icons.connectionFlagFinland,
                country: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_3_Country,
                parameters: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_3_Parameters,
                firstParameterQuality: Quality.good,
                price: context.texts.pagePublishedBodyConnectionsGroupOwnConnection_3_Price
              )
            ]
          )
        )
      )

    );

  }

}