import 'package:flutter/material.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/utils/color_manager.dart';
import '../../auth/log_in/presentation/screen/log_in_screen.dart';
import '../../dashboard/presentation/screens/account_type_screen.dart';
import '../../../core/widgets/nav_bar.dart';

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

    goNext();
  }

  void goNext() {
    Future.delayed(
      const Duration(seconds: 4),
          () {
        String? token =
        CacheHelper.getData(
          key: 'token',
        );

        if (token != null &&
            token.isNotEmpty) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) => NavBar(),
            ),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                  AccountTypeScreen(),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      ColorsManager.white,
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              "assets/icons/splash_icon.png",
              width: 120,
              height: 200,
            ),
          ),
        ],
      ),
    );
  }
}