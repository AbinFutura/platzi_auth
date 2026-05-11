import 'package:flutter/material.dart';
import 'package:platzi_app/features/auth/view_model/auth_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';

import '../../../core/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final auth =
        Provider.of<AuthViewModel>(
      context,
    );

    final user = auth.user;

    return Scaffold(
      backgroundColor:
          AppColors.background,

      appBar: AppBar(
        title: const Text('Profile'),

        actions: [

          IconButton(
            onPressed: () async {

              await auth.logout();

              if (context.mounted) {

                Navigator.pushNamedAndRemoveUntil(
                  context,

                  AppRoutes.login,

                  (route) => false,
                );
              }
            },

            icon: const Icon(
              Icons.logout,
            ),
          ),
        ],
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(24),

        child: Column(
          children: [

            CircleAvatar(
              radius: 50,

              backgroundImage:
                  NetworkImage(
                user!.avatar,
              ),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  profileTile(
                    title: 'Name',
                    value: user.name,
                  ),

                  profileTile(
                    title: 'Email',
                    value: user.email,
                  ),

                  profileTile(
                    title: 'Role',
                    value: user.role,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget profileTile({
    required String title,
    required String value,
  }) {

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 12,
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontWeight:
                  FontWeight.w600,
            ),
          ),

          Text(value),
        ],
      ),
    );
  }
}