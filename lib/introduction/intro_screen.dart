import 'package:eventlyproject/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_styles.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: '',
          bodyWidget: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(AppAssets.introEvently)),
                SizedBox(height: height * 0.04),
                Center(
                  child: Image.asset(
                    AppAssets.eventsEvently,
                    height: height * 0.42,
                    width: width * 1,
                  ),
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!.find_events_that_inspire_you,
                  style: AppStyles.bold20primary,
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!.dive_into_a_world_of_events,
                  style: Theme
                      .of(context)
                      .textTheme
                      .headlineSmall,
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
          decoration: PageDecoration(
            pageColor: Theme
                .of(context)
                .scaffoldBackgroundColor,
          ),

        ),
        PageViewModel(
          title: '',
          bodyWidget: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(AppAssets.introEvently)),
                SizedBox(height: height * 0.04),
                Center(
                  child: Image.asset(
                    AppAssets.planningEvently,
                    height: height * 0.42,
                    width: width * 1,
                  ),
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!.effortless_event_planning,
                  style: AppStyles.bold20primary,
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!
                      .take_the_hassle_out_of_organizing_events,
                  style: Theme
                      .of(context)
                      .textTheme
                      .headlineSmall,
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
          decoration: PageDecoration(
            pageColor: Theme
                .of(context)
                .scaffoldBackgroundColor,
          ),

        ),
        PageViewModel(
          title: '',
          bodyWidget: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(AppAssets.introEvently)),
                SizedBox(height: height * 0.04),
                Center(
                  child: Image.asset(
                    AppAssets.shareEvently,
                    height: height * 0.42,
                    width: width * 1,
                  ),
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!
                      .connect_with_friends_share_moments,
                  style: AppStyles.bold20primary,
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!.make_every_event_memorable,
                  style: Theme
                      .of(context)
                      .textTheme
                      .headlineSmall,
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
          decoration: PageDecoration(
            pageColor: Theme
                .of(context)
                .scaffoldBackgroundColor,
          ),

        ),
      ],

      done: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: AppColors.whiteLight,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryLight, width: 1),
        ),
        child: Icon(Icons.arrow_forward, color: AppColors.primaryLight),
      ),
      onDone: () {
        Navigator.of(context).pushReplacementNamed(AppRoutes.loginRouteName);
      },

      showBackButton: true,
      back: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: AppColors.whiteLight,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryLight, width: 1),
        ),
        child: Icon(Icons.arrow_back, color: AppColors.primaryLight),
      ),
      next: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: AppColors.whiteLight,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryLight, width: 1),
        ),
        child: Icon(Icons.arrow_forward, color: AppColors.primaryLight),
      ),

      dotsDecorator: DotsDecorator(
        color: Theme
            .of(context)
            .cardColor,
        activeColor: AppColors.primaryLight,
      ),
      dotsContainerDecorator: BoxDecoration(
        color: Theme
            .of(context)
            .scaffoldBackgroundColor,
      ),
    );
  }
}