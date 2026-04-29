import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

class OrderDetails extends StatelessWidget {
  final Map<String, dynamic> orderData;

  const OrderDetails({
    super.key,
    required this.orderData,
  });

  @override
  Widget build(BuildContext context) {

    /// 🔥 استخراج البيانات
    final orderNumber = orderData["orderNumber"] ?? "";
    final status = orderData["status"] ?? "";
    final createdAt = orderData["createdAt"] ?? "";
    final address = orderData["deliveryAddress"] ?? "";
    final items = orderData["items"] ?? [];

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
                    InkWell(
                      onTap: () {
                        Navigator.pop(context); // ✅ صح بدل push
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
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// 🟦 كارت الطلب
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    /// رقم الطلب
                    Text("رقم الطلب", style: TxtStyle.size18weight400Blue),
                    const SizedBox(height: 4),
                    Text(orderNumber, style: TxtStyle.size18weight700Blue),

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
                        Text("الحالة", style: TxtStyle.size16weight400black),
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// التاريخ
                    Text(
                      createdAt,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 📦 المنتجات
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Text("المنتجات", style: TxtStyle.size20weight700Black),
                    const SizedBox(height: 16),

                    ...items.map<Widget>((item) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("Product ID: ${item["productId"]}"),
                          Text("Quantity: ${item["quantity"]}"),
                          Text("Details: ${item["details"]}"),
                          const SizedBox(height: 12),
                        ],
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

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
                    Text("عنوان الاستلام",
                        style: TxtStyle.size14weight400grey),
                    Text(address, style: TxtStyle.size14weight400Black),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}