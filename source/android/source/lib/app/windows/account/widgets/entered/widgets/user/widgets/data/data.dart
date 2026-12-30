// Account window - Entered - User - Data

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Data extends StatelessWidget {

  const Data ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row (
            spacing: 8,
            children: [
              Flexible (
                child: Text (
                  context.texts.windowAccountEnteredBodyUserName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle (
                    fontWeight: FontWeight.w500,
                    fontSize: 15.5,
                    color: context.colors.windowBodyUserNameText
                  )
                )
              ),
              SvgPicture.asset (
                context.icons.windowBodyAccountNameEdit,
                width: 12.5,
                height: 12.5,
                colorFilter: ColorFilter.mode (
                  context.colors.windowBodyUserNameIcon,
                  BlendMode.srcIn
                )
              )
            ]
          ),
          Text (
            context.texts.windowAccountEnteredBodyUserUsersNum (127),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle (
              fontWeight: FontWeight.w500,
              fontSize: 15.5,
              color: context.colors.windowBodyUserSubscribers
            )
          )
        ]
      )

    );

  }

}