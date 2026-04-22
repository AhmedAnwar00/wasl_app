import 'package:flutter/material.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../features/home/presentation/widget/recent_activity.dart';
import '../../../../features/home/presentation/widget/stats_widget.dart';
import '../../../../features/suppliers/presentation/screen/new_order_supplier.dart';
import '../../../products/presentation/screens/my_products.dart';
import '../../../products/presentation/screens/product_add.dart';
import '../widgets/second_recent_activity.dart';
import '../widgets/second_stats_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 160,
            decoration: BoxDecoration(
              color: ColorsManager.textFieldBorder,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 55,horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("مرحباً",
                    style: TxtStyle.size16weight400White,
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Text("مصنع النور للاقمشه",
                    style: TxtStyle.size18weight700White,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 145, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SecondStatsWidgets(),
                SizedBox(height: 24),

                Transform.translate(offset: Offset(0, 0),
                  child: InkWell(onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> MyProducts()));
                  },
                    child: AppButton(buttonText: "اضافه منتج",
                      icon: Icons.add,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Text("آخر الطلبات",
                  style: TxtStyle.size18weight700Blue,
                ),

                Expanded(child: SecondRecentActivity()),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

