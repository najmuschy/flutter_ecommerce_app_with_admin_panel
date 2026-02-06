import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final VoidCallback deleteProduct;
  const ProductCard({super.key, required this.imageUrl, required this.name, required this.deleteProduct});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      height: 400,
      width: 400,
      child: Column(
        children: [
          Expanded(
            child: Card(
              elevation: 1,
              child: Image.network(imageUrl, fit: BoxFit.fill),
            ),
          ),
          const SizedBox(height: 2,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Expanded(child: Text(name, style: TextStyle(overflow: TextOverflow.ellipsis),)),
                IconButton(onPressed: deleteProduct, icon: const Icon(Icons.delete_rounded, color: Colors.red,)),
              ]
            ),
          )

        ],
      ),
    );
  }
}
