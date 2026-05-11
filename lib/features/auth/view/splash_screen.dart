import 'package:flutter/material.dart';
import 'package:platzi_app/features/auth/view_model/auth_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  Future<void> checkLogin() async {

    final auth =
        Provider.of<AuthViewModel>(
      context,
      listen: false,
    );

    final loggedIn =
        await auth.checkLogin();

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,

      loggedIn
          ? AppRoutes.home
          : AppRoutes.login,
    );
  }

  @override
  Widget build(BuildContext context) {

    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}