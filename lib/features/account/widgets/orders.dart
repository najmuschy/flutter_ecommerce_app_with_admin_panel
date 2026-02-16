import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/account/widgets/single_product.dart';
import 'package:amazon_clone/features/common/widgets/custom_loader.dart';
import 'package:amazon_clone/features/order/models/orders_model.dart';
import 'package:amazon_clone/features/order/screens/order_details_screen.dart';
import 'package:amazon_clone/features/order/services/order_repository.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Orders extends StatefulWidget {
  const Orders({Key? key}) : super(key: key);

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  List<OrdersModel>? orders;
  final OrderRepository orderServices = OrderRepository();

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  void fetchOrders() async {
    orders = await orderServices.fetchMyOrders(context: context);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return orders == null
        ? const CustomLoader()
        : Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.only(
                left: 15,
              ),
              child: const Text(
                'Your Orders',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(
                right: 15,
              ),
              child: Text(
                'See all',
                style: TextStyle(
                  color: GlobalVariables.selectedNavBarColor,
                ),
              ),
            ),
          ],
        ),
        // display orders
        Container(
          height: 170,
          padding: const EdgeInsets.only(
            left: 10,
            top: 20,
            right: 0,
          ),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: orders!.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/order-details',
                    arguments: orders![index],
                  );
                },
                child: Column(
                  children: [
                    SingleProduct(
                      image: orders![index].products[0].images[0],
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Text(DateFormat().format(DateTime.fromMicrosecondsSinceEpoch(orders![index].orderedAt))),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}