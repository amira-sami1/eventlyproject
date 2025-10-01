import 'package:eventlyproject/l10n/app_localizations.dart';
import 'package:eventlyproject/ui/home/widgets/custom_elevated_button.dart';
import 'package:eventlyproject/ui/home/widgets/custom_text_form_field.dart';
import 'package:eventlyproject/utils/app_assets.dart';
import 'package:eventlyproject/utils/app_colors.dart';
import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';

import '../../utils/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController(text: 'Amira');

  TextEditingController emailController = TextEditingController(
    text: 'amira@email.com',
  );

  TextEditingController passwordController = TextEditingController(
    text: '123456',
  );

  TextEditingController rePasswordController = TextEditingController(
    text: '123456',
  );

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.register,
          style: AppStyles.bold16black,
        ),
      ),
      body: Padding(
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
                      hintText: AppLocalizations.of(context)!.name,
                      prefixIcon: Icon(
                        Icons.person,
                        color: AppColors.greyColor,
                      ),
                      controller: nameController,
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return 'Please enter name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    CustomTextFormField(
                      hintText: AppLocalizations.of(context)!.email,
                      prefixIcon: Icon(Icons.email, color: AppColors.greyColor),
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
                      prefixIcon: Icon(Icons.lock, color: AppColors.greyColor),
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
                    CustomTextFormField(
                      controller: rePasswordController,
                      hintText: AppLocalizations.of(context)!.re_password,
                      prefixIcon: Icon(Icons.lock, color: AppColors.greyColor),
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
                        if (text != passwordController.text) {
                          return "Re-Password doesn't match password";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: height * 0.02),
                    CustomElevatedButton(
                      onPressed: register,
                      text: AppLocalizations.of(context)!.create_account,
                    ),
                    SizedBox(height: height * 0.02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.already_have_account,
                          style: AppStyles.bold16black,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            AppLocalizations.of(context)!.login,
                            style: AppStyles.bold16primary.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryLight,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void register() {
    if (formKey.currentState?.validate() == true) {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(AppRoutes.homeRouteName, (route) => false);
    }
  }
}
