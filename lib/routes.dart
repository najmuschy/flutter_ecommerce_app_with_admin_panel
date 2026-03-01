import 'package:amazon_clone/features/address/screens/address_screen.dart';
import 'package:amazon_clone/features/admin/screens/add_product_screen.dart';
import 'package:amazon_clone/features/admin/widgets/admin_bottom_nav.dart';
import 'package:amazon_clone/features/auth/screens/login_screen.dart';
import 'package:amazon_clone/features/common/widgets/bottom_nav_bar.dart';
import 'package:amazon_clone/features/home/screens/home_screen.dart';
import 'package:amazon_clone/features/home/screens/products_by_category.dart';
import 'package:amazon_clone/features/order/models/orders_model.dart';
import 'package:amazon_clone/features/order/screens/order_details_screen.dart';
import 'package:amazon_clone/features/product/screens/product_details.dart';
import 'package:flutter/material.dart';

import 'features/product/models/product_model.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/search/screens/search_screen.dart';

class AppRoutes{
  static Route<dynamic> routes(RouteSettings settings){

    late final Widget screenWidget ;

    switch(settings.name){
      case SplashScreen.routeName :
        screenWidget = SplashScreen() ;
      case LoginScreen.routeName:
        screenWidget = LoginScreen() ;
      case HomeScreen.routeName:
        screenWidget = HomeScreen();
      case BottomNavBar.routeName:
        screenWidget = BottomNavBar();
      case AdminBottomNav.routeName:
        screenWidget = AdminBottomNav();
      case AddProductScreen.routeName:
        screenWidget = AddProductScreen();
      case ProductsByCategory.routeName:
        final String category = settings.arguments as String;
        screenWidget = ProductsByCategory(category: category);
      case SearchScreen.routeName:
        final String searchQuery = settings.arguments as String;
        screenWidget = SearchScreen( searchQuery: searchQuery,);
      case ProductDetailScreen.routeName:
        final ProductModel product = settings.arguments as ProductModel;
        screenWidget = ProductDetailScreen(product: product);
      case AddressScreen.routeName:
        final String totalAmount = settings.arguments as String;
        screenWidget = AddressScreen(totalAmount: totalAmount);
      case OrderDetailScreen.routeName:
        final OrdersModel order = settings.arguments as OrdersModel;
        screenWidget = OrderDetailScreen(order: order);

      default:
        screenWidget = Scaffold(
          body: Center(
            child: Text('No Route Found'),
          ),
        ) ;
    }

    return MaterialPageRoute(builder: (context) => screenWidget) ;

  }
}