import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/account/widgets/orders.dart';
import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/features/common/widgets/app_logo.dart';
import 'package:amazon_clone/features/order/services/order_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';
import '../../auth/models/user_model.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final OrderRepository orderRepository =OrderRepository();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final UserModel user = Provider.of<UserProvider>(context).user;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(user),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                buildProfileActionButton(label: 'Your Orders', onPressed: (){}),
                SizedBox(width: 8,),
                buildProfileActionButton(label: 'Turn Seller', onPressed: (){}),
                ]
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                buildProfileActionButton(label: 'Log Out', onPressed: (){
                  final AuthService authService = AuthService();
                  authService.signOutUser(context);
                }),
                SizedBox(width: 8,),
                buildProfileActionButton(label: 'Your Wish List', onPressed: (){}),
                ]
            ),
            SizedBox(height: 12,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your Orders', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 20),),
                TextButton(onPressed: (){}, child: Text('See All', style: TextStyle(color:GlobalVariables.selectedNavBarColor),))
              ],
            ),
            SizedBox(height: 12,),
            Orders(),

          ]
        ),
      )
    );
  }

  Expanded buildProfileActionButton({required String label, required VoidCallback onPressed}) {
    return Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: GlobalVariables.greyBackgroundCOlor,
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                    border: Border.all(color: Colors.black12, width: 2),
                  ),
                  child: TextButton(onPressed: onPressed, child: Text(label, style: TextStyle(color: Colors.black),)),
                ),
              );
  }

  AppBar buildAppBar(UserModel user) {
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
        child: AppLogo(height: 60, fit: BoxFit.contain,),
      ),
      actions: [
        IconButton(onPressed: (){}, icon: const Icon(Icons.notifications_outlined, color: Colors.black,)),
        IconButton(onPressed: (){}, icon: const Icon(Icons.search_outlined, color: Colors.black,))
      ],
      bottom: PreferredSize(preferredSize: Size.fromHeight(16.0), child: Container(
        padding: EdgeInsets.symmetric(vertical: 2, horizontal: 16),
        alignment: Alignment.centerLeft,
        child: RichText(text: TextSpan(
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
          ),
          children: [
            TextSpan(text: 'Hello, ', style: TextStyle(fontWeight: FontWeight.w200)),
            TextSpan(text: 'User', style: TextStyle(fontWeight: FontWeight.w600)),
          ]
        ))
      )),
    );
  }
}
