import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/widgets/app_button.dart';

import '../../../../core/utils/txt_manager.dart';
import '../../../home/presentation/screen/home_page.dart';
import 'order_details.dart';

class OrderSuccess extends StatelessWidget {
  final Map<String, dynamic> orderData;

  const OrderSuccess({
    super.key,
    required this.orderData,
  });

  @override
  Widget build(BuildContext context) {

    /// 🔥 استخراج البيانات بشكل آمن
    final orderNumber = orderData["orderNumber"] ?? "----";
    final status = orderData["status"] ?? "Pending";
    final createdAt = orderData["createdAt"] ?? "";

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 170),
        child: Column(
          children: [

            /// ✅ أيقونة النجاح
            Image.asset(
              "assets/icons/ok.png",
              color: ColorsManager.green,
            ),

            const SizedBox(height: 16),

            /// العنوان
            Text(
              "تم إرسال الطلب بنجاح",
              style: TxtStyle.size26weight400blue,
            ),

            const SizedBox(height: 8),

            /// الوصف
            Text(
              "تم إرسال طلبك إلى المورد وسيتم مراجعته قريبًا",
              textAlign: TextAlign.center,
              style: TxtStyle.size14weight400grey,
            ),

            const SizedBox(height: 16),

            /// 🟦 كارت الطلب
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
                        style: TxtStyle.size18weight400Blue,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        orderNumber,
                        style: TxtStyle.size18weight700Blue,
                      ),
                    ],
                  ),

                  const Divider(height: 25),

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
                        child: Text(
                          status,
                          style: TxtStyle.size12weight400Red,
                        ),
                      ),
                      Text(
                        "الحالة",
                        style: TxtStyle.size16weight400black,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// التاريخ
                  Text(
                    createdAt,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            /// 🔥 زر التفاصيل
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderDetails(
                      orderData: orderData,
                    ),
                  ),
                );
              },
              child: AppButton(buttonText: "عرض تفاصيل الطلب"),
            ),

            const SizedBox(height: 24),

            /// 🔙 رجوع للرئيسية
            InkWell(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomePage(),
                  ),
                      (route) => false,
                );
              },
              child: Text(
                "العودة للرئيسية",
                style: TxtStyle.size16weight700Blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}