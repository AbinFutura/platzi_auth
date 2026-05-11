import 'package:flutter/material.dart';
import 'package:platzi_app/core/routes/app_routes.dart';
import 'package:platzi_app/core/routes/route_generator.dart';
import 'package:platzi_app/core/theme/app_theme.dart';
import 'package:platzi_app/features/auth/view_model/auth_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context)=> AuthViewModel())
    ],
    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
      return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}

