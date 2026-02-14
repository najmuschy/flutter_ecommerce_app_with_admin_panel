import 'dart:convert';
import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class SearchProductRepository {
  Future<List<ProductModel>?> searchProducts(
    BuildContext context,
    String query,
  ) async {
    try {
      List<ProductModel> products = [];
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.getProductsBySearch(query));
      final Response response = await get(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );
      responseHandler(
        response: response,
        onSuccess: () {
          final responseBody = jsonDecode(response.body);
          Logger().i(responseBody.toString());
          for (Map<String, dynamic> item in responseBody) {
            products.add(ProductModel.fromMap(item));
          }
        },
        context: context,
      );
      return products;
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
      return null;
    }
  }
}
