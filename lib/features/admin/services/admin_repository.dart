import 'dart:convert';
import 'dart:io';

import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/admin/models/sales.dart';
import 'package:amazon_clone/features/order/models/orders_model.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';

import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

Logger logger = Logger();

class AdminRepository {
  Future<void> addProduct({
    required BuildContext context,
    required String name,
    required String description,
    required double price,
    required double quantity,
    required String category,
    required List<File> images,
  }) async {
    try {
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final cloudinary = CloudinaryPublic('dcx8q3e4a', 'product_images');
      List<String> imageUrls = [];
      for (int i = 0; i < images.length; i++) {
        CloudinaryResponse res = await cloudinary.uploadFile(
          CloudinaryFile.fromFile(images[i].path, folder: name),
        );
        imageUrls.add(res.secureUrl);
      }
      final Map<String, dynamic> requestBody = {
        'name': name,
        'description': description,
        'price': price,
        'quantity': quantity,
        'category': category,
        'images': imageUrls,
      };
      final Uri uri = Uri.parse(Urls.adminPostProduct);
      final Response response = await post(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
        body: jsonEncode(requestBody),
      );

      responseHandler(
        response: response,
        onSuccess: () {
          showSnackbar(context: context, message: 'Product Added Successfully');
          Navigator.pushReplacementNamed(context, '/admin-bottom-nav');
        },
        context: context,
      );
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
    }
  }

  Future<List<ProductModel>?> getProducts(BuildContext context) async {
    List<ProductModel> products = [];
    try {
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.adminGetProducts);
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
          logger.i(responseBody);
          for (Map<String, dynamic> item in responseBody) {
            products.add(ProductModel.fromMap(item));
          }
        },
        context: context,
      );
      return products;
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
      logger.i(e);
      return null;
    }
  }

  Future<void> deleteProducts(BuildContext context, String id) async {
    try {
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.adminDeleteProduct);
      final Map<String, dynamic> responseBody = {'id': id};
      final Response response = await post(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
        body: jsonEncode(responseBody),
      );
      responseHandler(
        response: response,
        onSuccess: () {
          showSnackbar(
            context: context,
            message: 'Product Deleted Successfully',
          );
        },
        context: context,
      );
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
    }
  }

  Future<void> changeOrderStatus({
    required BuildContext context,
    required int status,
    required OrdersModel order,
    required Null Function() onSuccess,
  }) async {
    try {
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.updateOrderStatus);
      final Response response = await post(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
        body: jsonEncode({'orderId': order.id, 'status': status}),
      );
      responseHandler(
        response: response,
        onSuccess: onSuccess,
        context: context,
      );
    } catch (e) {}
  }

  Future<List<OrdersModel>?> fetchAllOrders({required BuildContext context}) async {
    try {
      final List<OrdersModel> orders = [];
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.adminGetOrders);
      final Response response = await get(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );
      final responseBody = jsonDecode(response.body);
      responseHandler(
        response: response,
        onSuccess: (){
          for(Map<String, dynamic> item in responseBody){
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
  Future<Sales?> getAnalytics({required BuildContext context}) async {
    try {
      late Sales sales;
      final String? token =
          await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.adminGetAnalytics);
      final Response response = await get(
        uri,
        headers: {
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );
      final responseBody = jsonDecode(response.body);
      responseHandler(
        response: response,
        onSuccess: (){
          sales = Sales.fromJson(responseBody);
        },
        context: context,
      );
      return sales;
    } catch (e) {
      showSnackbar(context: context, message: e.toString());
      return null ;
    }
  }
}
