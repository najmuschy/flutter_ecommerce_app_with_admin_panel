import 'package:amazon_clone/app.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => AuthProvider()),
    ChangeNotifierProvider(create: (context) => UserProvider()),
  ], child: AmazonClone(),));

}

