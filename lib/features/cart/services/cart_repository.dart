import 'dart:convert';

import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/auth/models/user_model.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class CartRepository {
  Future<void> addToCart(BuildContext context, String productId) async {
    try {
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.addToCart);
      final requestBody = {'id': productId};
      final Response response = await post(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
        body: jsonEncode(requestBody),
      );
      final responseBody = jsonDecode(response.body);
      responseHandler(
        response: response,
        onSuccess: () {
          Provider.of<UserProvider>(
            context,
            listen: false,
          ).setUser(UserModel.fromMap(responseBody));
          showSnackbar(context: context, message: 'Product added to cart');
        },
        context: context,
      );
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
    }
  }

  Future<void> removeFromCart(BuildContext context, String productId) async {
    try {
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.deleteFromCart(productId));

      final Response response = await delete(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );
      final responseBody = jsonDecode(response.body);
      responseHandler(
        response: response,
        onSuccess: () {
          Provider.of<UserProvider>(
            context,
            listen: false,
          ).setUser(UserModel.fromMap(responseBody));
          showSnackbar(
            context: context,
            message: 'Product reduced / Removed from cart',
          );
        },
        context: context,
      );
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
    }
  }
}
