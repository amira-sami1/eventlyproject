import 'package:eventlyproject/l10n/app_localizations.dart';
import 'package:eventlyproject/ui/home/widgets/custom_elevated_button.dart';
import 'package:eventlyproject/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import '../providers/app_language_provider.dart';
import '../providers/app_theme_provider.dart';
import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: Image.asset(AppAssets.introEvently)),
                SizedBox(height: height * 0.04),
                Center(
                  child: Image.asset(
                    AppAssets.experienceEvently,
                    height: height * 0.42,
                    width: width * 1,
                  ),
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!.personalize_your_experience,
                  style: AppStyles.bold20primary,
                ),
                SizedBox(height: height * 0.03),
                Text(
                  AppLocalizations.of(context)!.choose_your_preferred,
                  style: Theme
                      .of(context)
                      .textTheme
                      .headlineSmall,
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: height * 0.01),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.language,
                      style: AppStyles.medium20primary,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 1),
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: AppColors.primaryLight,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Provider.of<AppLanguageProvider>(
                                  context, listen: false)
                                  .changeLanguage("en");
                            },
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Provider
                                      .of<AppLanguageProvider>(context)
                                      .appLanguage == "en"
                                      ? AppColors.primaryLight
                                      : AppColors.transparentColor,
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: Flag(
                                  Flags.united_states_of_america,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          GestureDetector(
                            onTap: () {
                              Provider.of<AppLanguageProvider>(
                                  context, listen: false)
                                  .changeLanguage("ar");
                            },
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Provider
                                      .of<AppLanguageProvider>(context)
                                      .appLanguage == "ar"
                                      ? AppColors.primaryLight
                                      : AppColors.transparentColor,
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: Flag(
                                  Flags.egypt,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.01,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.theme,
                      style: AppStyles.medium20primary,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 1),
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: AppColors.primaryLight,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Provider.of<AppThemeProvider>(
                                  context, listen: false)
                                  .changeTheme(ThemeMode.light);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Provider
                                      .of<AppThemeProvider>(context)
                                      .appTheme == ThemeMode.light
                                      ? AppColors.primaryLight
                                      : AppColors.transparentColor,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(Icons.wb_sunny, size: 25,
                                  color: Colors.orange),
                            ),
                          ),
                          const SizedBox(width: 12),

                          GestureDetector(
                            onTap: () {
                              Provider.of<AppThemeProvider>(
                                  context, listen: false)
                                  .changeTheme(ThemeMode.dark);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Provider
                                      .of<AppThemeProvider>(context)
                                      .appTheme == ThemeMode.dark
                                      ? AppColors.primaryLight
                                      : AppColors.transparentColor,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                  Icons.nightlight_round, size: 25,
                                  color: Colors.blueGrey),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02,),
                CustomElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed(
                        AppRoutes.introRouteName);
                    },
                  text: AppLocalizations.of(context)!.lets_start,
                  textStyle: AppStyles.medium20white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
