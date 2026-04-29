import 'package:flutter/material.dart';

import '../../../../core/utils/txt_manager.dart';
import '../../data/order_details_model.dart';

class MerchantInfoSection extends StatelessWidget {
  final OrderDetailsModel model;

  const MerchantInfoSection({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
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
            "بيانات التاجر",
            style: TxtStyle
                .size20weight700Black,
          ),

          const SizedBox(
              height: 18),

          Text(
            model.supplierName,
            style: TxtStyle
                .size14weight700Black,
          ),

          const SizedBox(
              height: 15),

          rowItem(
            Icons.location_on_outlined,
            model.supplierCity,
          ),

          const SizedBox(
              height: 12),

          rowItem(
            Icons.phone_outlined,
            model.supplierPhone,
          ),

          const SizedBox(
              height: 12),

          rowItem(
            Icons.location_on_outlined,
            "عنوان التسليم: ${model.deliveryAddress}",
          ),
        ],
      ),
    );
  }

  Widget rowItem(
      IconData icon,
      String text,
      ) {
    return Row(
      mainAxisAlignment:
      MainAxisAlignment.end,
      children: [
        Flexible(
          child: Text(
            text,
            textAlign:
            TextAlign.end,
          ),
        ),
        const SizedBox(width: 8),
        Icon(
          icon,
          color: Colors.grey,
        ),
      ],
    );
  }
}