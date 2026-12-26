// Home page - Drawer - Main

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'widgets/accountoption/accountoption.dart';
import 'widgets/arsenaloption/arsenaloption.dart';
import 'widgets/feedbackoption/feedbackoption.dart';
import 'widgets/languageoption/languageoption.dart';
import 'widgets/netoption/netoption.dart';
import 'widgets/separator/separator.dart';
import 'widgets/walletoption/walletoption.dart';



class Main extends StatelessWidget {

  const Main ({
    super.key
  });


  @override build (BuildContext context) {

    return (

      Expanded (
        child: Container (
          padding: const EdgeInsets.symmetric (
            horizontal: 20 - 8,
            vertical: 12
          ),
          color: context.colors.drawerBack,
          child: LayoutBuilder (
            builder: (BuildContext context, BoxConstraints constraints) {
              return (
                SingleChildScrollView (
                  child: ConstrainedBox (
                    constraints: BoxConstraints (
                      minHeight: constraints.maxHeight
                    ),
                    child: const Column (
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10,
                      children: [
                        LanguageOption (),
                        FeedbackOption (),
                        Separator (),
                        ArsenalOption (),
                        NetOption (),
                        Separator (),
                        AccountOption (),
                        WalletOption ()
                      ]
                    )
                  )
                )
              );
            }
          )
        )
      )

    );

  }

}