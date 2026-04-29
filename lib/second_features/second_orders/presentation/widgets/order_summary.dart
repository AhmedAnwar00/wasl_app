import 'package:flutter/material.dart';
import '../../../../core/utils/txt_manager.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "ملخص الطلب",
            style: TxtStyle.size20weight700Black,
          ),
          const SizedBox(height: 18),

          item("المنتج المطلوب", "قماش قطن مصري"),
          const SizedBox(height: 16),

          item("الكمية", "50 وحدة"),
          const SizedBox(height: 16),

          item("ملاحظات التاجر", "لون أبيض فقط"),
        ],
      ),
    );
  }

  Widget item(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          title,
          style: TxtStyle.size14weight400grey,
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TxtStyle.size14weight400Black,
        ),
      ],
    );
  }
}