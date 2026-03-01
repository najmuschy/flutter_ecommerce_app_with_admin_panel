import 'package:amazon_clone/features/auth/screens/login_screen.dart';
import 'package:amazon_clone/features/auth/screens/splash_screen.dart';
import 'package:amazon_clone/features/home/screens/home_screen.dart';
import 'package:amazon_clone/routes.dart';
import 'package:flutter/material.dart';

import 'constants/global_variables.dart';

class AmazonClone extends StatelessWidget {
  const AmazonClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getThemeData(),
      initialRoute: SplashScreen.routeName,
      onGenerateRoute: AppRoutes.routes,
    );
  }








  ThemeData getThemeData() {
    return ThemeData(
      scaffoldBackgroundColor: GlobalVariables.greyBackgroundCOlor,
      colorScheme: ColorScheme.light(
        primary: GlobalVariables.secondaryColor,
      ),
      appBarTheme : AppBarThemeData(

        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.black,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
                  (states) => IconThemeData(color : states.contains(WidgetState.selected)? GlobalVariables.selectedNavBarColor : GlobalVariables.unselectedNavBarColor)
          ),
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (states) => TextStyle(fontSize: 12, color: states.contains(WidgetState.selected)? GlobalVariables.selectedNavBarColor : GlobalVariables.unselectedNavBarColor,
                fontWeight: FontWeight.w400,
              )
          )
      )
    );
  }
}
