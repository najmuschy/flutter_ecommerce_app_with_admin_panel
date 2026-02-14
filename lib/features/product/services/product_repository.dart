import 'dart:convert';

import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';

class ProductRepository{



  Future<List<ProductModel>?> getProductsByCategory(BuildContext context, String category) async {
    try{
      List<ProductModel> products = [];
      final String? token = await Provider.of<AuthProvider>(context, listen: false).getToken();
      final Uri uri = Uri.parse(Urls.getProductsByCategory(category));
      final Response response = await get(uri, headers:{
        'Content-type': 'application/json; charset=UTF-8',
        'x-auth-token':token!
      });
      responseHandler(response: response, onSuccess: (){
        final responseBody = jsonDecode(response.body);
        for(Map<String,dynamic>item in responseBody){
          products.add(ProductModel.fromMap(item));
        }
      }, context: context);
      return products;
  }catch(e){
      showSnackbar(context: context, message: e.toString());
      return null;
    }
    }
    Future<void> postProductRating(BuildContext context, ProductModel product, double rating)async{
      try{
        final String? token = await Provider.of<AuthProvider>(context, listen: false).getToken();
        final Uri uri = Uri.parse(Urls.postProductRating);
        final Map<String, dynamic> requestBody = {
          'id' : product.id,
          'rating' : rating,
        };
        final Response response = await post(uri, headers:{
          'Content-type': 'application/json; charset=UTF-8',
          'x-auth-token':token!
        }, body: jsonEncode(requestBody));
        responseHandler(response: response, onSuccess: (){}
        , context: context);

      }catch(e){
        showSnackbar(context: context, message: e.toString());
      }
    }
}