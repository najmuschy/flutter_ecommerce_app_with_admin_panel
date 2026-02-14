import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:amazon_clone/features/auth/models/user_model.dart';
import 'package:amazon_clone/features/product/screens/product_details.dart';
import 'package:amazon_clone/features/search/services/search_product_repository.dart';
import 'package:amazon_clone/features/search/widgets/searched_product.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  static const String routeName = '/search-screen';
  final String searchQuery;
  const SearchScreen({super.key, required this.searchQuery});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController _searchController;
  final SearchProductRepository _searchProductRepository = SearchProductRepository();
  List<ProductModel> _products = [];
  @override
  void initState() {
    // TODO: implement initState
    _searchController = TextEditingController(text: widget.searchQuery);
    searchProducts(widget.searchQuery);
    super.initState();
  }

  Future<void> searchProducts(String query) async {

    _products = (await _searchProductRepository.searchProducts(context, query))!;
    _searchController.text = query;
    setState(() {});
  }



  @override
  Widget build(BuildContext context) {
    UserModel user = Provider.of<UserProvider>(context, listen: true).user;
    return Scaffold(
      appBar: buildAppBar(_searchController, user, searchProducts),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListView.builder(
          itemCount: _products.length,
          itemBuilder: (context, index) {
            return InkWell(
                onTap: (){
                  Navigator.of(context).pushNamed('/product-details', arguments: _products[index]);
                },
                child: SearchedProduct(product: _products[index]));
          },
        ),
      ),
    );
  }
}

PreferredSize buildAppBar(TextEditingController searchController, UserModel user, Function(String query)searchProducts) {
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
            onChanged: (value){
              if(value.isNotEmpty){
                searchProducts(value);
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
