import 'package:flutter/material.dart';
import 'package:platzi_app/core/utlis/snackbars.dart';
import 'package:platzi_app/core/utlis/validators.dart';
import 'package:platzi_app/features/auth/view_model/auth_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

import '../../../core/routes/app_routes.dart';


import '../../../core/widgets/custom_textfield.dart';
import '../../../core/widgets/primary_button.dart';


import '../widgets/auth_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final formKey =
      GlobalKey<FormState>();

  Future<void> login() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    final auth =
        Provider.of<AuthViewModel>(
      context,
      listen: false,
    );

    try {

      final success =
          await auth.login(
        email:
            emailController.text.trim(),

        password:
            passwordController.text.trim(),
      );

      if (success && mounted) {

        Navigator.pushReplacementNamed(
          context,
          AppRoutes.home,
        );
      }

    } catch (e) {

      Snackbars.showError(
        context,
        e.toString(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final auth =
        Provider.of<AuthViewModel>(
      context,
    );

    return Scaffold(
      backgroundColor:
          AppColors.background,

      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.all(24),

          child: Form(
            key: formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Spacer(),

                const AuthHeader(
                  title:
                      AppStrings.welcomeBack,

                  subtitle:
                      AppStrings.loginSubtitle,
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  controller:
                      emailController,

                  hintText:
                      AppStrings.email,

                  validator:
                      Validators.validateEmail,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller:
                      passwordController,

                  hintText:
                      AppStrings.password,

                  obscureText: true,

                  validator:
                      Validators.validatePassword,
                ),

                const SizedBox(height: 30),

                PrimaryButton(
                  text:
                      AppStrings.login,

                  onTap: login,

                  isLoading:
                      auth.isLoading,
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}