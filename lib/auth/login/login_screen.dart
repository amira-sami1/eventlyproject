import 'package:eventlyproject/l10n/app_localizations.dart';
import 'package:eventlyproject/ui/home/widgets/custom_elevated_button.dart';
import 'package:eventlyproject/ui/home/widgets/custom_text_form_field.dart';
import 'package:eventlyproject/utils/app_assets.dart';
import 'package:eventlyproject/utils/app_colors.dart';
import 'package:eventlyproject/utils/app_routes.dart';
import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController(
    text: 'amira@email.com',
  );

  TextEditingController passwordController = TextEditingController(
    text: '123456',
  );

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(AppAssets.logo),
                SizedBox(height: height * 0.02),
                Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTextFormField(
                        hintText: AppLocalizations.of(context)!.email,
                        prefixIcon: Icon(
                          Icons.email,
                          color: AppColors.greyColor,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        controller: emailController,
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return 'Please enter email';
                          }
                          final bool emailValid = RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                          ).hasMatch(text);
                          if (!emailValid) {
                            return 'Please enter valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: height * 0.02),
                      CustomTextFormField(
                        controller: passwordController,
                        hintText: AppLocalizations.of(context)!.password,
                        prefixIcon: Icon(
                          Icons.lock,
                          color: AppColors.greyColor,
                        ),
                        suffixIcon: Icon(
                          Icons.visibility_off,
                          color: AppColors.greyColor,
                        ),
                        obscureText: true,
                        obscuringCharacter: '*',
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return 'Please enter password';
                          }
                          if (text.length < 6) {
                            return 'Password should be at least 6 chars.';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              AppLocalizations.of(context)!.forget_password,
                              style: AppStyles.bold16primary.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryLight,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      CustomElevatedButton(
                        onPressed: login,
                        text: AppLocalizations.of(context)!.login,
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.dont_have_account,
                            style: AppStyles.bold16black,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(
                                context,
                              ).pushNamed(AppRoutes.registerRouteName);
                            },
                            child: Text(
                              AppLocalizations.of(context)!.create_account,
                              style: AppStyles.bold16primary.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryLight,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.primaryLight,
                              thickness: 2,
                              indent: width * 0.04,
                              endIndent: width * 0.04,
                            ),
                          ),
                          Text(
                            AppLocalizations.of(context)!.or,
                            style: AppStyles.medium16primary,
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.primaryLight,
                              thickness: 2,
                              indent: width * 0.04,
                              endIndent: width * 0.04,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      CustomElevatedButton(
                        onPressed: () {},
                        text: AppLocalizations.of(context)!.login_with_google,
                        backgroundColor: AppColors.transparentColor,
                        borderColor: AppColors.primaryLight,
                        textStyle: AppStyles.medium20primary,
                        hasIcon: true,
                        iconName: Brand(Brands.google, size: 30),
                        mainAxisAlignment: MainAxisAlignment.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login() {
    if (formKey.currentState?.validate() == true) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
    }
  }
}
