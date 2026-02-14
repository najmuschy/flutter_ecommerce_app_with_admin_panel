import 'dart:convert';

import 'package:amazon_clone/constants/urls.dart';
import 'package:amazon_clone/core/response_handler.dart';
import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/providers/auth_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class HomeRepository{

  Future<ProductModel?> getDealOfTheDay(BuildContext context) async{
    try{

      ProductModel? product ;
      final String? token = await Provider.of<AuthProvider>(context, listen: false).getToken() ;
      final Uri uri = Uri.parse(Urls.getDealOfTheDay);
      final Response response = await get(uri, headers: {
        'Content-type': 'application/json; charset=UTF-8',
        'x-auth-token': token!,
      });
      Logger().i(response.statusCode);
      final responseBody= jsonDecode(response.body);
      responseHandler(response: response, onSuccess:(){
        product = ProductModel.fromMap(responseBody);
      }, context: context);
      return product ;
    }catch(e){
      showSnackbar(context: context, message: e.toString());
      return null;
    }
}
}