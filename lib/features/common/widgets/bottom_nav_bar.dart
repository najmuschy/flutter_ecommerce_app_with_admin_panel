import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/account/screens/acccount_screen.dart';
import 'package:amazon_clone/features/cart/screens/cart_screen.dart';
import 'package:amazon_clone/features/home/screens/home_screen.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BottomNavBar extends StatefulWidget {
  static const String routeName = '/bottom-nav-bar';
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _screen = [
    const HomeScreen(),
    const AccountScreen(),
    const CartScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    final int cartLen = context.watch<UserProvider>().user.cart.length;
    return Scaffold(
      body: _screen[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: [
          buildNavigationDestination(label: 'Home', icon:Icons.home_outlined, isSelected: _selectedIndex==0),
          buildNavigationDestination(label: 'Profile', icon:Icons.person_outline, isSelected: _selectedIndex==1),
          buildNavigationDestination(label: 'Cart', badge: Badge(
            label: Text(cartLen.toString()),
            backgroundColor: Colors.red,
            child: Icon(Icons.shopping_cart_outlined),
          ), isSelected: _selectedIndex==2),

        ],
      ),
    );
  }

  NavigationDestination buildNavigationDestination({
    required String label,
    IconData? icon,
    required bool isSelected,
    Widget? badge,
  }) => NavigationDestination(
    icon: Container(
      decoration: BoxDecoration(
        border: isSelected? Border(top: BorderSide(width: 4, color: GlobalVariables.selectedNavBarColor)):null
      ),
        child: badge ?? Icon(icon)),
    label: label,
  );
}
