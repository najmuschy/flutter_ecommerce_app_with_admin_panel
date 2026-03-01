import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/features/common/widgets/app_logo.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash-screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  AuthService authService = AuthService();

  @override
  void initState() {
    super.initState();
    moveToNextScreen();
  }

  Future<void> moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 3));
    Logger log = Logger();
    AuthService getUser = AuthService();
    await getUser.getUserData(context: context);
    UserModel user = Provider.of<UserProvider>(context, listen: false).user;
    String? token =
    await Provider.of<AuthProvider>(context, listen: false).getToken();
    log.i(token.toString());
    log.i(user.toString());


    if (token!=null) {
      user.type=='user'? Navigator.pushReplacementNamed(context, '/bottom-nav-bar') : Navigator.pushReplacementNamed(context, '/admin-bottom-nav');
    } else {
      Navigator.pushReplacementNamed(context, '/login-screen');
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Spacer(),
              AppLogo(height: 250, width: 250),
              Spacer(),
              CircularProgressIndicator(),
              SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }
}
