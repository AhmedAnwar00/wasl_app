import 'package:flutter/material.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/second_app_text_field.dart';

class PricingSection extends StatelessWidget {
  final TextEditingController
  priceController;

  final TextEditingController
  minQtyController;

  final TextEditingController
  qtyController;

  const PricingSection({
    super.key,
    required this.priceController,
    required this.minQtyController,
    required this.qtyController,
  });

  @override
  Widget build(
      BuildContext context) {
    return Container(
      margin:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius:
        BorderRadius.circular(
            16),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.end,
        children: [
          Text(
            "التسعير والمخزون",
            style: TxtStyle
                .size20weight700Black,
          ),

          const SizedBox(
              height: 16),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .end,
                  children: [
                    Text(
                      "الحد الأدني",
                      style: TxtStyle
                          .size16weight400black,
                    ),
                    const SizedBox(
                        height:
                        8),
                    secondAppTextField(
                      hintTxt:
                      'أضف الحد الأدني',
                      textEditingController:
                      minQtyController,
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .end,
                  children: [
                    Text(
                      "السعر",
                      style: TxtStyle
                          .size16weight400black,
                    ),
                    const SizedBox(
                        height:
                        8),
                    secondAppTextField(
                      hintTxt:
                      '0.00',
                      textEditingController:
                      priceController,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(
              height: 16),

          Text(
            "الكمية المتاحة",
            style: TxtStyle
                .size14weight400grey,
          ),

          const SizedBox(
              height: 8),

          secondAppTextField(
            hintTxt:
            'أضف الكمية المتاحة',
            textEditingController:
            qtyController,
          ),
        ],
      ),
    );
  }
}