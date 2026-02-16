import 'package:amazon_clone/features/account/widgets/single_product.dart';
import 'package:amazon_clone/features/admin/services/admin_repository.dart';
import 'package:amazon_clone/features/admin/services/admin_repository.dart';
import 'package:amazon_clone/features/common/widgets/custom_loader.dart';
import 'package:amazon_clone/features/order/models/orders_model.dart';
import 'package:amazon_clone/features/order/screens/order_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {
  List<OrdersModel>? orders;
  final AdminRepository adminServices = AdminRepository();

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  void fetchOrders() async {
    orders = await adminServices.fetchAllOrders(context: context);
    setState(() {});
    Logger().i(orders);
  }

  @override
  Widget build(BuildContext context) {
    return orders == null
        ? const CustomLoader()
        : GridView.builder(
      itemCount: orders!.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 1,
          crossAxisCount: 2),
      itemBuilder: (context, index) {
        final orderData = orders![index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              OrderDetailScreen.routeName,
              arguments: orderData,
            );
          },
          child: SizedBox(
            height: 250,
            child: Column(
              children: [
                SingleProduct(
                  image: orderData.products[0].images[0],
                ),
                SizedBox(
                  width: double.infinity,
                  child: Center(child: Text(DateFormat('MMMM d, yyyy', 'en_US').format(DateTime.fromMillisecondsSinceEpoch(orderData.orderedAt)))),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}