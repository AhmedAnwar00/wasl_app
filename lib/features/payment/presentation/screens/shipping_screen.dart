import 'package:flutter/material.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

class ShippingScreen extends StatelessWidget {
  const ShippingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔷 Header
            Container(
              width: double.infinity,
              height: 140,
              decoration: const BoxDecoration(
                color: Color(0xff1E63D5),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 50, right: 16, left: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_forward_ios,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "تفاصيل الطلب",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔷 Order Info
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  /// 🔹 رقم الطلب بس
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("رقم الطلب",
                              style: TxtStyle.size16weight400black),
                          const SizedBox(height: 4),
                          Text("HGO-356",
                              style: TxtStyle.size18weight700Black),
                        ],
                      ),
                    ],
                  ),

                  const Divider(height: 20),

                  /// 🔹 الحالة + التاريخ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// 🔹 الشمال (badge)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xffF3E5F5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "قيد الشحن",
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      /// 🔹 اليمين (الحالة + التاريخ)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("الحالة", style: TxtStyle.size16weight400black),
                          const SizedBox(height: 16),
                          Text(
                            "السبت 7 مارس 2026 - 23:12",
                            style: TxtStyle.size14weight400grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// 🔷 Timeline
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                   Text("مراحل الطلب",
                      style:
                      TxtStyle.size20weight700Black),

                   SizedBox(height: 20),

                  _step("تم ارسال الطلب", Icons.inventory_2_outlined, true),
                  _step("قيد المراجعة", Icons.sync, true),
                  _step("بانتظار الدفع", Icons.payment, true),
                  _step("تم الدفع", Icons.check, true),
                  _step("قيد الشحن", Icons.local_shipping, true),
                  _step("تم الاستلام", Icons.handshake, false, isLast: true),
                ],
              ),
            ),

            /// 🔷 Price
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("تفاصيل السعر",
                      style:
                      TxtStyle.size22weight700Black),

                  const SizedBox(height: 16),

                  _row("38", "الكمية"),
                  const SizedBox(height: 10),
                  _row("3500 جنيه مصري", "الإجمالي", bold: true),
                ],
              ),
            ),

            /// 🔷 Order Details
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "تفاصيل الطلب",
                    style: TxtStyle.size20weight700Black,
                  ),

                  const SizedBox(height: 16),

                  _item("المنتج", "قمصان رجالية"),

                  const SizedBox(height: 12),

                  _item("تفاصيل اضافية", "قمصان قطن أبيض"),

                  const SizedBox(height: 12),

                  _item(
                    "عنوان الاستلام",
                    "القاهرة، شارع عباس، مبني 23",
                  ),
                ],
              ),
            ),

            /// 🔷 Supplier
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("بيانات المورد",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 16),

                  const Text("مصنع النور للأقمشة",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),
                  _iconRow(Icons.location_on_outlined, "القاهرة"),
                  _iconRow(Icons.phone_outlined, "01077885624"),
                  _iconRow(Icons.email_outlined, "shop2@gmail.com"),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// 🔹 Card
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity, // 👈 مهم جداً
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12), // 👈 مسافة بين الكروت بس
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  /// 🔹 Step (Timeline)
  Widget _step(String text, IconData icon, bool active,
      {bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          text,
          style: TextStyle(
              color: active ? Colors.black : Colors.grey),
        ),

        const SizedBox(width: 12),

        Column(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor:
              active ? const Color(0xff1E63D5) : Colors.grey.shade300,
              child: Icon(icon,
                  size: 18,
                  color: active ? Colors.white : Colors.grey),
            ),

            if (!isLast)
              Container(
                width: 2,
                height: 45,
                color: active
                    ? const Color(0xff1E63D5)
                    : Colors.grey.shade300,
              ),
          ],
        ),
      ],
    );
  }

  /// 🔹 Row
  Widget _row(String value, String title, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(value,
            style: TextStyle(
                fontWeight:
                bold ? FontWeight.bold : FontWeight.normal)),
        Text(title, style:  TextStyle(color: ColorsManager.txtGrey)),
      ],
    );
  }

  /// 🔹 Text
  Widget _text(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }

  /// 🔹 Icon Row
  Widget _iconRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(text),
          const SizedBox(width: 6),
          Icon(icon, size: 18),
        ],
      ),
    );
  }
  Widget _item(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          title,
          style: TxtStyle.size14weight400grey,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TxtStyle.size14weight400Black,
        ),
      ],
    );
  }
}