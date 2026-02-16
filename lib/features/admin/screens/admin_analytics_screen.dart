import 'package:amazon_clone/features/admin/models/sales.dart';
import 'package:amazon_clone/features/admin/services/admin_repository.dart';
import 'package:amazon_clone/features/admin/widgets/analytics_chart.dart';
import 'package:amazon_clone/features/common/widgets/custom_loader.dart';
import 'package:flutter/material.dart';

class AdminAnalyticsScreen extends StatefulWidget {
  const AdminAnalyticsScreen({super.key});

  @override
  State<AdminAnalyticsScreen> createState() => _AdminAnalyticsScreenState();
}

class _AdminAnalyticsScreenState extends State<AdminAnalyticsScreen> {
  Sales? sale ;
  final AdminRepository admin= AdminRepository();
  @override
  void initState() {
    // TODO: implement initState
    getAnalytics(context);
    super.initState();
  }

  Future<void> getAnalytics(BuildContext context) async{
    sale = (await admin.getAnalytics(context: context))!;
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(8),
        child: sale!= null?Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text('Total Revenue:  \$${sale?.totalEarnings}', style: TextStyle(fontSize: 24),),
            SizedBox(height: 32,),
            SizedBox(
              width: double.infinity,
                height: 200,
                child: BarChartSample3(sales: sale!,),
            ),
          ],
        ): CustomLoader()
      ),
    );
  }
}
