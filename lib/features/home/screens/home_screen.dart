import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/features/home/services/home_repository.dart';
import 'package:amazon_clone/features/product/models/product_model.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/global_variables.dart';
import '../../../providers/user_provider.dart';
import '../../auth/models/user_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home-screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController _searchController = TextEditingController();
  final AuthService _authService = AuthService();
  final HomeRepository _homeRepository = HomeRepository();
  ProductModel? product ;
  @override
  void initState() {
    // TODO: implement initState
    _authService.getUserData(context: context);
    getDealOfDay(context);
    super.initState();
  }
  Future<void> getDealOfDay(BuildContext context) async{
    final ProductModel? deal = await _homeRepository.getDealOfTheDay(context);
    setState(() {
      product = deal ;
    });
  }


  void signOutUser(BuildContext context) {
    _authService.signOutUser(context);
  }

  @override
  Widget build(BuildContext context) {
    final UserModel user = Provider.of<UserProvider>(context).user;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(user, _searchController),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            children: [
              buildTopCategoriesSection(),
              SizedBox(height: 10),
              buildCarouselSlider(),
              SizedBox(height: 10),
              product!=null? buildDealOfTheDay(context,product!): Center(child: Text('No deals available'),),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDealOfTheDay(context, ProductModel product) {
    return Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deal of the day',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                InkWell(
                  onTap: (){
                    Navigator.of(context).pushNamed('/product-details', arguments: product);
                  },
                  child: SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: Image.network(
                      product.images[0],
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: Card(
                    elevation: 1,
                    child: Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text('\$${product.price}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                        Text(product.name,style: TextStyle(fontSize: 16),)
                      ]),
                    ),
                  ),
                ),
                SizedBox(
                  height: 100,
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 2,
                      children:
                        product.images.map((image)=>
                          Image.network(image, fit: BoxFit.cover, height: 100, width: 100,)
                        ).toList()
                    ),
                  ),
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16).copyWith(left: 8),
                  child: TextButton(onPressed: () {}, child: Text('See All', style: TextStyle(color: Colors.cyan, fontSize: 16),),)
                )

              ],
            );
  }

  CarouselSlider buildCarouselSlider() {
    return CarouselSlider(
      items:
          GlobalVariables.carouselImages.map((i) {
            return Builder(
              builder: (BuildContext context) {
                return SizedBox(child: Image.network(i, fit: BoxFit.cover));
              },
            );
          }).toList(),
      options: CarouselOptions(
        height: 190,
        autoPlay: true,
        viewportFraction: 1,
      ),
    );
  }

  SizedBox buildTopCategoriesSection() {
    return SizedBox(
      height: 90,
      width: double.infinity,
      child: ListView.builder(
        itemExtent: 75,
        scrollDirection: Axis.horizontal,
        itemCount: GlobalVariables.categoryImages.length,
        itemBuilder: (context, index) {
          final String currentCategory = GlobalVariables.categoryImages[index]['title']!;
          return GestureDetector(
            onTap: () {
              Navigator.of(context).pushNamed('/products-by-category', arguments: currentCategory);
            },
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      '${GlobalVariables.categoryImages[index]['image']}',
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 2),
                Text(currentCategory),
              ],
            ),
          );
        },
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
