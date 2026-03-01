import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/features/common/widgets/stars.dart';
import 'package:flutter/material.dart';

class SearchedProduct extends StatelessWidget {
  static const String routeName = '/searched-product';
  final ProductModel product;
  const SearchedProduct({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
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

    return Column(
      children: [
        Card(
          elevation: 1,
          color: Colors.white,
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4.0),
                child: Image.network(
                  product.images[0],
                  fit: BoxFit.cover,
                  height: 135,
                  width: 135,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      width: 235,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                        maxLines: 2,
                      ),
                    ),
                    Container(
                      width: 235,
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      child: Stars(rating: avgRating,),
                    ),
                    Container(
                      width: 235,
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      child: Text(
                        '\$${product.price}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                      ),
                    ),
                    Container(
                      width: 235,
                      padding: const EdgeInsets.only(left: 10),
                      child: const Text('Eligible for FREE Shipping'),
                    ),
                    Container(
                      width: 235,
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      child: const Text(
                        'In Stock',
                        style: TextStyle(
                          color: Colors.teal,
                        ),
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}