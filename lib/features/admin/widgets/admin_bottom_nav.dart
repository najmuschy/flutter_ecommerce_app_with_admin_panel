import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/admin/screens/admin_analytics_screen.dart';
import 'package:amazon_clone/features/admin/screens/admin_order_screen.dart';
import 'package:amazon_clone/features/admin/screens/posted_products_screen.dart';
import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/features/common/widgets/app_logo.dart';
import 'package:flutter/material.dart';

class AdminBottomNav extends StatefulWidget {
  static const String routeName = '/admin-bottom-nav';
  const AdminBottomNav({super.key});

  @override
  State<AdminBottomNav> createState() => _AdminBottomNavState();
}

class _AdminBottomNavState extends State<AdminBottomNav> {
  int _selectedIndex = 0;
  final List<Widget> _screen = [
    PostedProductsScreen(),
    const AdminAnalyticsScreen(),
    const AdminOrdersScreen(),
  ];

  void changeSelectedIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: _screen[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: changeSelectedIndex,
        destinations: [
          buildNavigationDestination(label: 'Home', icon: Icons.home_outlined, isSelected: _selectedIndex == 0),
          buildNavigationDestination(label: 'Analytics', icon: Icons.analytics_outlined, isSelected: _selectedIndex == 1),
          buildNavigationDestination(label: 'Orders', icon: Icons.delivery_dining_outlined, isSelected: _selectedIndex == 2),

        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/add-product-screen');
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        backgroundColor: GlobalVariables.selectedNavBarColor,
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  NavigationDestination buildNavigationDestination({
    required String label,
    required IconData icon,
    required bool isSelected,
  }) => NavigationDestination(
      icon: Container(
          decoration: BoxDecoration(
            border: isSelected
                ? Border(top: BorderSide(width: 4, color: GlobalVariables.selectedNavBarColor))
                : null,
          ),
          child: Icon(icon)), label: label,
  );
}

AppBar buildAppBar(BuildContext context) {
  return AppBar(
    elevation: 1,
    flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: GlobalVariables.appBarGradient,
        )
    ),
    automaticallyImplyLeading: false,

    title: Container(
      padding: EdgeInsets.all(16),
      child: AppLogo(fit: BoxFit.contain,height: 60,),
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Text('Admin Panel', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
      ),
      Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: IconButton(onPressed: (){
          AuthService authService = AuthService();
          authService.signOutUser(context);
        }, icon: Icon(Icons.login_outlined), color: Colors.black,)
      ),

    ],
  );
}
