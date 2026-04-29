import 'package:flutter/material.dart';
import 'package:wasl_app/features/payment/presentation/screens/payment_method.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../suppliers/presentation/screen/order_details.dart';

class PaymentStart extends StatelessWidget {
  final Map<String, dynamic> orderData;

  const PaymentStart({
    super.key,
    required this.orderData,
  });

  @override
  Widget build(BuildContext context) {

    /// 🔥 استخراج البيانات
    final orderNumber = orderData["orderNumber"] ?? "";
    final status = orderData["status"] ?? "";
    final createdAt = orderData["createdAt"] ?? "";
    final totalAmount = orderData["totalAmount"] ?? 0;
    final address = orderData["deliveryAddress"] ?? "";

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔵 HEADER
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: ColorsManager.textFieldBorder,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    /// 🔙 رجوع
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OrderDetails(
                              orderData: orderData, // ✅ FIX
                            ),
                          ),
                        );
                      },
                      child: const Icon(
                        Icons.arrow_forward_ios_outlined,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      "تفاصيل الطلب",
                      style: TxtStyle.size20weight700White,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [

                  /// 🔷 كارت الطلب
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            /// الحالة
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: ColorsManager.backGround,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                status,
                                style: TxtStyle.size12weight400Blue,
                              ),
                            ),

                            /// البيانات
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("رقم الطلب", style: TxtStyle.size18weight400Blue),
                                const SizedBox(height: 4),
                                Text(orderNumber, style: TxtStyle.size18weight700Black),
                                const SizedBox(height: 8),
                                Text(createdAt, style: TxtStyle.size14weight400grey),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 💰 السعر
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorsManager.textFieldBorder),
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text("!قبل المورد طلبك", style: TxtStyle.size14weight700Black),
                            const SizedBox(width: 8),
                            Image.asset("assets/icons/accept_order.png"),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "أكمل عملية الدفع لبدء الشحن",
                          style: TxtStyle.size14weight400Black,
                        ),

                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text("جنيه مصري", style: TxtStyle.size18weight700Blue),
                                const SizedBox(width: 6),
                                Text("$totalAmount", style: TxtStyle.size18weight700Blue),
                              ],
                            ),
                            Text("المبلغ الإجمالي", style: TxtStyle.size14weight400grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// 💳 زر الدفع
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PaymentMethod(),
                    ),
                  );
                },
                child: AppButton(buttonText: 'ادفع الآن'),
              ),
            ),

            const SizedBox(height: 24),

            /// 📍 العنوان
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("عنوان الاستلام", style: TxtStyle.size14weight400grey),
                    Text(address, style: TxtStyle.size14weight400Black),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}