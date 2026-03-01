

import 'dart:convert';
import 'dart:ui';

import 'package:amazon_clone/features/common/widgets/showSnackBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';

void responseHandler({
  required Response response,
  required VoidCallback onSuccess,
  required BuildContext context,
}){
  Logger logger = Logger();
  switch(response.statusCode){
    case 200:
      onSuccess();
      logger.i(jsonDecode(response.body));
      break;
    case 400:
      showSnackbar(context: context, message: jsonDecode(response.body)['msg']);
      logger.i(jsonDecode(response.body));
      break;
    case 500:
      showSnackbar(context: context, message: jsonDecode(response.body)['error']);
      logger.i(jsonDecode(response.body));
      break;
    default:
      showSnackbar(context: context, message: response.body);
      logger.i(jsonDecode(response.body));


  }
}