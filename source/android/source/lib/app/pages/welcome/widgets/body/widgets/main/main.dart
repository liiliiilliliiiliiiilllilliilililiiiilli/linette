// Welcome page - Body - Main

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/hooks/periodictick/periodictick.dart';
import 'widgets/card/card.dart';
import 'widgets/dots/dots.dart';



class Main extends HookWidget {

  const Main ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <int> page = useState (0);

    final ValueNotifier <int> autoReset = useState (0);

    final ObjectRef <bool> isUserScrolling = useRef (false);


    const double maxContentWidth = 560;


    const int count = 3;


    final PageController controller = usePageController (
      initialPage: count * 1000
    );


    final List <List <String>> frames = useMemoized (() => [
      [
        context.icons.carouselWelcomeFunctionality_1,
        context.icons.carouselWelcomeFunctionality_2,
        context.icons.carouselWelcomeFunctionality_3
      ],
      [
        context.icons.carouselWelcomeOpenness_1,
        context.icons.carouselWelcomeOpenness_2,
        context.icons.carouselWelcomeOpenness_3
      ],
      [
        context.icons.carouselWelcomeMindfulness_1,
        context.icons.carouselWelcomeMindfulness_2,
        context.icons.carouselWelcomeMindfulness_3
      ]
    ], [context.icons]);


    final List <String> captions = [
      context.texts.pageWelcomeBodyCenterCarouselFunctionality,
      context.texts.pageWelcomeBodyCenterCarouselOpenness,
      context.texts.pageWelcomeBodyCenterCarouselMindfulness
    ];


    usePeriodicTick (const Duration (milliseconds: 5000), () {

      if (isUserScrolling.value) {

        return;

      }


      if (controller.hasClients) {

        controller.nextPage (
          duration: const Duration (milliseconds: 300),
          curve: Curves.easeInOutCubic
        );

      }

    }, resetToken: autoReset.value);


    bool onNotification (ScrollNotification notification) {

      if ((notification is ScrollStartNotification) && (notification.dragDetails != null)) {

        isUserScrolling.value = true;

        autoReset.value += 1;

      }


      if (notification is ScrollEndNotification) {

        isUserScrolling.value = false;

        autoReset.value += 1;

      }


      return false;

    }


    return (

      Center (
        child: ConstrainedBox (
          constraints: const BoxConstraints (
            maxWidth: maxContentWidth
          ),
          child: SizedBox (
            height: 280,
            child: Column (
              children: [
                Expanded (
                  child: Stack (
                    children: [
                      NotificationListener <ScrollNotification> (
                        onNotification: onNotification,
                        child: PageView.builder (
                          controller: controller,
                          onPageChanged: (int index) {
                            page.value = index % count;
                          },
                          itemBuilder: (BuildContext context, int index) {
                            return (
                              CardComponent (
                                frames: frames [index % count],
                                caption: captions [index % count],
                                isActive: (index % count) == page.value
                              )
                            );
                          }
                        )
                      ),
                      Positioned (
                        width: 14,
                        top: 0,
                        left: 0,
                        bottom: 0,
                        child: IgnorePointer (
                          child: Container (
                            decoration: BoxDecoration (
                              gradient: LinearGradient (
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  context.colors.bodyBackPrime,
                                  context.colors.bodyBackPrime.withAlpha (0)
                                ]
                              )
                            )
                          )
                        )
                      ),
                      Positioned (
                        width: 14,
                        top: 0,
                        right: 0,
                        bottom: 0,
                        child: IgnorePointer (
                          child: Container (
                            decoration: BoxDecoration (
                              gradient: LinearGradient (
                                begin: Alignment.centerRight,
                                end: Alignment.centerLeft,
                                colors: [
                                  context.colors.bodyBackPrime,
                                  context.colors.bodyBackPrime.withAlpha (0)
                                ]
                              )
                            )
                          )
                        )
                      )
                    ]
                  )
                ),
                const SizedBox (
                  height: 16
                ),
                DotsComponent (
                  count: count,
                  page: page.value
                )
              ]
            )
          )
        )
      )

    );

  }

}