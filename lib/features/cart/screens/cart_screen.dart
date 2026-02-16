import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/auth/models/user_model.dart';
import 'package:amazon_clone/features/cart/widgets/cart_product.dart';
import 'package:amazon_clone/features/cart/widgets/cart_subtotal.dart';
import 'package:amazon_clone/features/common/widgets/custom_button.dart';
import 'package:amazon_clone/features/search/screens/search_screen.dart';
import 'package:amazon_clone/providers/user_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  TextEditingController searchController = TextEditingController();
  void navigateToSearchScreen(String query) {
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }



  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    double sum = 0.00;
    user.cart
        .map((cartItem) => sum += cartItem['quantity'] * cartItem['product']['price'] as int)
        .toList();

    return Scaffold(
      appBar: buildAppBar(user, searchController),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CartSubtotal(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomButton(
                label: 'Proceed to Buy (${user.cart.length} items)',
                onSubmit: () {
                  Navigator.of(context).pushNamed('/address', arguments: sum.toString());
                },
                color: Colors.yellow[600],
              ),
            ),
            const SizedBox(height: 15),
            Container(
              color: Colors.black12.withOpacity(0.08),
              height: 1,
            ),
            const SizedBox(height: 5),
            ListView.builder(
              itemCount: user.cart.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return CartProduct(
                  index: index,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  PreferredSize buildAppBar(UserModel user, TextEditingController searchController) {
    return PreferredSize(
      preferredSize: Size.fromHeight(110),

      child: AppBar(
        elevation: 1,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: GlobalVariables.appBarGradient),
        ),
        automaticallyImplyLeading: false,
        titleSpacing: 2,
        title: Expanded(
          child: Container(
            margin: EdgeInsets.only(top: 16, left: 16, bottom: 8),
            child: TextFormField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(horizontal: 8),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black12),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                hintText: 'Search Amazon.in',
                hintStyle: TextStyle(color: Colors.black, fontSize: 18),
              ),
              onFieldSubmitted: (value){
                if(value.isNotEmpty){
                  Navigator.of(context).pushNamed('/search-screen', arguments: value);
                  searchController.text = '';
                }
              },
            ),
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(top: 16, right: 8),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.mic_outlined, color: Colors.black),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(4.0),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF69DDD4), Color(0xFF90E7E3)],
              ),
            ),
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            alignment: Alignment.centerLeft,
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.location_on_outlined, color: Colors.black),
                Expanded(
                  child: Text(
                    'Delivery To ${user.address}',
                    style: TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

