import 'package:amazon_clone/constants/global_variables.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';
import '../../auth/models/user_model.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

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
                buildProfileActionButton(label: 'Log Out', onPressed: (){}),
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
            SizedBox(
              height: 200,
              width: double.infinity,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index){
                  return Container(
                    height: 200,
                    width: 200,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: GlobalVariables.selectedNavBarColor,
                    ),
                    child: Text('item'),
                  );
                  }),
            )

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
        child: Image.asset('assets/images/amazon_in.png', height: 80, width: 100, color: Colors.black,),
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
