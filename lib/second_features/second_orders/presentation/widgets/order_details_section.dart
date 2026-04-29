import 'package:flutter/material.dart';

import '../../../../core/utils/txt_manager.dart';
import '../../data/order_details_model.dart';

class OrderDetailsSection extends StatelessWidget {
  final OrderDetailsModel model;

  const OrderDetailsSection({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    final itemData =
    model.items.isNotEmpty
        ? model.items.first
        : null;

    return Container(
      width: double.infinity,
      margin:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            12),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.end,
        children: [
          Text(
            "تفاصيل الطلب",
            style: TxtStyle
                .size20weight700Black,
          ),

          const SizedBox(
              height: 18),

          item(
            "المنتج المطلوب",
            itemData
                ?.productName ??
                "",
          ),

          const SizedBox(
              height: 16),

          item(
            "الكمية",
            "${itemData?.quantity ?? 0} وحدة",
          ),

          const SizedBox(
              height: 16),

          item(
            "ملاحظات التاجر",
            model.notes,
          ),
        ],
      ),
    );
  }

  Widget item(
      String title,
      String value,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.end,
      children: [
        Text(
          title,
          style: TxtStyle
              .size14weight400grey,
        ),
        const SizedBox(
            height: 6),
        Text(
          value,
          style: TxtStyle
              .size14weight400Black,
        ),
      ],
    );
  }
}