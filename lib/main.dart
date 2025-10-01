import 'package:eventlyproject/auth/login/login_screen.dart';
import 'package:eventlyproject/auth/register/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'introduction/intro_screen.dart';
import 'introduction/welcome_screen.dart';
import 'l10n/app_localizations.dart';
import 'providers/app_language_provider.dart';
import 'providers/app_theme_provider.dart';
import 'ui/home/home_screen.dart';
import 'utils/app_routes.dart';
import 'utils/app_theme.dart';

void main(){
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppLanguageProvider(),),
        ChangeNotifierProvider(create: (context) => AppThemeProvider(),)
      ],
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.loginRouteName,
      routes: {
        AppRoutes.welcomeRouteName : (context) => WelcomeScreen(),
        AppRoutes.introRouteName : (context) => IntroScreen(),
        AppRoutes.loginRouteName: (context) => LoginScreen(),
        AppRoutes.registerRouteName: (context) => RegisterScreen(),
        AppRoutes.homeRouteName : (context) => HomeScreen(),
      },
      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}