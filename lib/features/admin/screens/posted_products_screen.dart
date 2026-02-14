import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/features/admin/services/admin_product_repository.dart';
import 'package:amazon_clone/features/admin/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class PostedProductsScreen extends StatefulWidget {
  const PostedProductsScreen({super.key});

  @override
  State<PostedProductsScreen> createState() => _PostedProductsScreenState();
}

class _PostedProductsScreenState extends State<PostedProductsScreen> {
  List<ProductModel>? products;
  final AdminProductRepository _adminProductRepository =
      AdminProductRepository();
  @override
  void initState() {
    // TODO: implement initState
    getProducts();
    super.initState();
  }

  Future<void> getProducts() async {
    products = await _adminProductRepository.getProducts(context);
    setState(() {});
  }
  Future<void> deleteProducts(String id) async{
    Logger().i(id);
    await _adminProductRepository.deleteProducts(context, id);
  }

  @override
  Widget build(BuildContext context) {
    return products == null
        ? const Center(child: CircularProgressIndicator())
        : Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: products!.length,
              itemBuilder: (context, index) {
                final product = products![index];
                return ProductCard(
                  imageUrl: product.images[0],
                  name: product.name,
                  deleteProduct: () {

                    deleteProducts(product.id);
                    setState(() {
                      products!.removeAt(index);
                    });
                  },
                );
              },
            ),
          ),
        );
  }
}
