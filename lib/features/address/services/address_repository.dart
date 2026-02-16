
import 'dart:convert';

import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/auth/models/user_model.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class AddressRepository{


  Future<void> completeOrder({required BuildContext context , required String address, required totalPrice}) async{
    try{
      final String? token = await Provider.of<AuthProvider>(context,listen: false).getToken();
      final Uri uri = Uri.parse(Urls.completeOrder);
      final Response response = await post(uri, headers: {
        'Content-type': 'application/json; charset=UTF-8',
        'x-auth-token': token!,
      }, body: jsonEncode({
        'cart': Provider.of<UserProvider>(context, listen: false).user.cart,
        'address': address,
        'totalPrice': totalPrice,
      }));
      final responseBody = jsonDecode(response.body);

      responseHandler(response: response, onSuccess: (){
        UserModel user = Provider.of<UserProvider>(context, listen: false).user;
        user = user.copyWith(cart: []);
        Provider.of<UserProvider>(context, listen: false).setUser(user);
        showSnackbar(context: context, message: 'Order Placed');
      }, context: context);

    }catch(e){
      showSnackbar(context: context, message:e.toString());
      Logger().t(e.toString());
    }
  }

  Future<void> updateAddress({required BuildContext context , required String address}) async{
    try{
      final String? token = await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.saveUserAddress);
      final Response response = await post(uri, headers: {
        'Content-type': 'application/json; charset=UTF-8',
        'x-auth-token': token!,

      }, body: jsonEncode({
        'address': address,
      }));
      final responseBody = jsonDecode(response.body);
      responseHandler(response: response, onSuccess: (){
        UserModel user = UserModel.fromMap(responseBody);
        Provider.of<UserProvider>(context, listen: false).setUser(user);
        showSnackbar(context: context, message: 'Order Placed');
      }, context: context);
  }catch(e){
    showSnackbar(context: context, message: e.toString()) ;
    }
  }
}