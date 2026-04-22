import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/widgets/app_button.dart';

import '../../../../core/utils/txt_manager.dart';
import '../../../home/presentation/screen/home_page.dart';
import 'order_details.dart';

class OrderSuccess extends StatelessWidget {
  const OrderSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 170),
        child: Column(
          children: [
             Image.asset("assets/icons/ok.png",
             color: ColorsManager.green,
             ),

             SizedBox(height: 16),
             Text(
              "تم إرسال الطلب بنجاح",
              style: TxtStyle.size26weight400blue,
            ),

             SizedBox(height: 8),

            /// الوصف
             Text(
              "تم إرسال طلبك إلى المورد وسيتم مراجعته قريبًا",
              textAlign: TextAlign.center,
              style: TxtStyle.size14weight400grey
            ),

             SizedBox(height: 16),

            /// كارت الطلب
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  /// رقم الطلب
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "رقم الطلب",
                        style: TxtStyle.size18weight400Blue
                      ),
                      SizedBox(height: 4),
                      Text(
                        "HGO-356",
                        style: TxtStyle.size18weight700Blue
                      ),
                    ],
                  ),

                   Divider(height: 25),

                  /// الحالة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: ColorsManager.orange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child:  Text(
                          "قيد المراجعة",
                          style: TxtStyle.size12weight400Red
                        ),
                      ),

                       Text(
                        "الحالة",
                        style: TxtStyle.size16weight400black,
                      ),
                    ],
                  ),

                   SizedBox(height: 16),

                  /// التاريخ
                   Text(
                    "السبت 7 مارس، 2026 - 23:12",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 22),
            InkWell(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> OrderDetails()));

            },
                child: AppButton(buttonText: "عرض تفاصيل الطلب")),
            SizedBox(
              height: 24,
            ),
            InkWell(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));

            },
              child: Text("العودة للرئيسية",
              style: TxtStyle.size16weight700Blue,
              ),
            )
          ],
        ),
      ),
    );
  }
}
