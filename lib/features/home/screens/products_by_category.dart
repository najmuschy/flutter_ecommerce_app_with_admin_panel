import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/features/product/services/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ProductsByCategory extends StatefulWidget {
  static const String routeName = '/products-by-category';
  final String category;
  const ProductsByCategory({super.key, required this.category});

  @override
  State<ProductsByCategory> createState() => _ProductsByCategoryState();
}


class _ProductsByCategoryState extends State<ProductsByCategory> {

  final ProductRepository _productRepository = ProductRepository();
  List<ProductModel> _products = [];
  @override
  void initState() {
    // TODO: implement initState
    getProductsByCategory();
    super.initState();
  }
  Future<void> getProductsByCategory()async {
    _products = (await _productRepository.getProductsByCategory(context, widget.category))!;
    setState((){});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(widget.category),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 4,
            childAspectRatio: 0.6
          ),
          itemCount: _products.length,
          itemBuilder: (context, index) {
            final ProductModel product = _products[index];
            double avgRating = 0;
            double totalRating = 0;
            double count = 0;
            for(var item in product.ratings){
              count++ ;
              totalRating = totalRating+ item.rating ;
            }
            if(count>0){
              avgRating = totalRating/count;
            }
            return InkWell(

              onTap: (){
                Navigator.of(context).pushNamed('/product-details', arguments: product);
              },
              child: Container(

                width: 400,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        height: 500,
                        child: Image.network(product.images[0], fit: BoxFit.cover),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        color: Colors.white,
                        elevation: 1,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold ),),
                              RichText(
                                text: TextSpan(
                                  text: '\$${product.price}  ',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  children: [TextSpan(text: '${product.quantity} available', style: TextStyle(color: Colors.black))],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  spacing: 2,
                                  children: [
                                    Icon(Icons.star, color: Colors.amber,),
                                    Text(avgRating.toString())
                                 ]
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

PreferredSize buildAppBar(String category) {
  return PreferredSize(
    preferredSize: Size.fromHeight(60),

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
          child: Text('Continue shopping for $category'),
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
    ),
  );
}

