import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';

class StatsWidget extends StatelessWidget {
  final int shippingCount;
  final int reviewCount;
  final int monthlyOrders;

  const StatsWidget({
    super.key,
    required this.shippingCount,
    required this.reviewCount,
    required this.monthlyOrders,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildCard(
            icon: Image.asset("assets/icons/icon_green.png", width: 24),
            number: shippingCount.toString(),
            title: "قيد الشحن",
          ),
          _buildCard(
            icon: Image.asset("assets/icons/icon_yellow.png", width: 24),
            number: reviewCount.toString(),
            title: "قيد المراجعة",
          ),
          _buildCard(
            icon: Image.asset("assets/icons/icon_blue.png", width: 24),
            number: monthlyOrders.toString(),
            title: "طلبات هذا الشهر",
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required Widget icon,
    required String number,
    required String title,
  }) {
    return Expanded(
      child: Container(
        height: 140,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: ColorsManager.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            icon,
            const SizedBox(height: 8),

            /// الرقم
            Text(
              number,
              style: TxtStyle.size16weight700Black,
            ),

            const SizedBox(height: 4),

            /// العنوان
            Text(
              title,
              maxLines: 2, // 👈 يخلي كلهم نفس الارتفاع
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TxtStyle.size14weight400grey,
            ),
          ],
        ),
      ),
    );
  }
}