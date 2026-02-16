import 'dart:convert';

import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/features/order/models/orders_model.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';

class OrderRepository {
  Future<List<OrdersModel>?> fetchMyOrders({
    required BuildContext context,
  }) async {
    try {
      List<OrdersModel> orders = [];
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.fetchMyOrders);
      final Response response = await get(
        uri,
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );
      final responseBody = jsonDecode(response.body);
      responseHandler(
        response: response,
        onSuccess: () {
          for (var item in responseBody) {
            orders.add(OrdersModel.fromMap(item));
          }
        },
        context: context,
      );
      return orders;
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
      return null;
    }
  }


}
