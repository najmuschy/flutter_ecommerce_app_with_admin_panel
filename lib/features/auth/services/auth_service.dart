import 'dart:convert';

import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/auth/models/user_model.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';
Logger logger = Logger();
class AuthService {
  Future<void> signUpUser({
    required BuildContext context,
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final UserModel user = UserModel(
        id: '',
        name: name,
        email: email,
        password: password,
        address: '',
        token: '',
        type: '',
        cart: [],
      );
      final Map<String, dynamic> userMap = user.toMap();
      final Uri uri = Uri.parse(Urls.signUpUrl);
      final Response response = await post(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(userMap),
      );
      responseHandler(
        response: response,
        onSuccess: () {
          showSnackbar(
            context: context,
            message: 'Account Created. Now you can Log In',
          );
        },
        context: context,
      );
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
    }
  }

  Future<void> logInUser({required String email, required String password, required BuildContext context}) async{
    try{
      final String body = jsonEncode({
        'email' : email,
        'password' : password,
      });
      final Uri uri = Uri.parse(Urls.signInUrl) ;
      Response response = await post(uri, headers: {'Content-Type' : 'application/json; charset=UTF-8'}, body: body);
      final responseBody = jsonDecode(response.body);
      logger.i(responseBody);
      responseHandler(response: response, onSuccess: (){

        Provider.of<AuthProvider>(context,listen: false).setToken(responseBody['token']);
        Provider.of<UserProvider>(context,listen:false).setUser(UserModel.fromMap(responseBody));
        Navigator.of(context).pushNamedAndRemoveUntil('/bottom-nav-bar', (route) => false);
      }, context: context);
    }catch(e){
      showSnackbar(context: context, message: e.toString());
      logger.i(e.toString());
    }
  }


  Future<void> getUserData({required BuildContext context}) async {
    try{

      final String? token = await Provider.of<AuthProvider>(context,listen: false).getToken();
      if(token==null){
        Navigator.of(context).pushNamedAndRemoveUntil('login-screen', (route)=>false);
        return;
      }
      final Uri uri = Uri.parse(Urls.verifyTokenUrl);

      Response response = await get(uri, headers: {
        'Content-type' : 'application/json; charset=UTF-8',
        'x-auth-token' : token
      });
      if(response==false){
        Navigator.of(context).pushNamedAndRemoveUntil('login-screen', (route)=>false);
        return;
      }
      final Uri getUserDataUri = Uri.parse(Urls.getUserDataUrl);
      Response userData = await get(getUserDataUri, headers: {
        'Content-type' : 'application/json; charset=UTF-8',
        'x-auth-token' : token
      });
      responseHandler(response: userData, onSuccess: (){
        Provider.of<UserProvider>(context,listen: false).setUser(UserModel.fromMap(jsonDecode(userData.body)));
      }, context: context);

    }catch(e){
      showSnackbar(context: context, message: e.toString());
      logger.i(jsonDecode(e.toString()));
    }
  }


  void signOutUser(BuildContext context){
    Provider.of<AuthProvider>(context,listen: false).clearToken();
    Navigator.pushNamedAndRemoveUntil(context, '/login-screen', (route) => false);
  }
}
