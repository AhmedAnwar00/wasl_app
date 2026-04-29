import 'package:flutter/material.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../data/order_details_model.dart';

class OrderStepsSection extends StatelessWidget {
  final OrderDetailsModel model;

  const OrderStepsSection({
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
            "مراحل الطلب",
            style: TxtStyle
                .size20weight700Black,
          ),

          const SizedBox(
              height: 18),

          ...List.generate(
            model.timeline.length,
                (index) {
              final item =
              model.timeline[index];

              return step(
                convertTitle(
                    item.title),
                getIcon(
                    item.title),
                item.isCompleted ||
                    item.isCurrent,
                index !=
                    model.timeline
                        .length -
                        1,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget step(
      String title,
      IconData icon,
      bool active,
      bool showLine,
      ) {
    return SizedBox(
      height: 72,
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.end,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
            const EdgeInsets.only(
                top: 8),
            child: Text(
              title,
              style: TxtStyle
                  .size14weight400Black,
            ),
          ),

          const SizedBox(width: 12),

          Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration:
                BoxDecoration(
                  shape:
                  BoxShape.circle,
                  color: active
                      ? ColorsManager
                      .textFieldBorder
                      : Colors.grey
                      .shade300,
                ),
                child: Icon(
                  icon,
                  color:
                  Colors.white,
                  size: 18,
                ),
              ),

              if (showLine)
                Container(
                  width: 2,
                  height: 34,
                  color: active
                      ? ColorsManager
                      .textFieldBorder
                      : Colors.grey
                      .shade300,
                ),
            ],
          ),
        ],
      ),
    );
  }

  String convertTitle(
      String title) {
    switch (title) {
      case "OrderPlaced":
        return "وصل الطلب";

      case "UnderReview":
        return "قيد المراجعة";

      case "AwaitingPayment":
        return "بانتظار الدفع";

      case "Paid":
        return "تم الدفع";

      case "InTransit":
        return "قيد الشحن";

      case "Delivered":
        return "تم الاستلام";

      default:
        return title;
    }
  }

  IconData getIcon(
      String title) {
    switch (title) {
      case "OrderPlaced":
        return Icons
            .shopping_bag_outlined;

      case "UnderReview":
        return Icons
            .rate_review_outlined;

      case "AwaitingPayment":
        return Icons
            .payments_outlined;

      case "Paid":
        return Icons
            .check_circle_outline;

      case "InTransit":
        return Icons
            .local_shipping_outlined;

      case "Delivered":
        return Icons
            .inventory_2_outlined;

      default:
        return Icons
            .radio_button_checked;
    }
  }
}