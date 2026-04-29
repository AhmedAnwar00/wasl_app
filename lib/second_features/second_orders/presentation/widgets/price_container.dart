import 'package:flutter/material.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/app_txt_field.dart';
import '../../../../core/widgets/second_app_text_field.dart';

class PriceContainer extends StatelessWidget {
  PriceContainer({super.key});

  final TextEditingController priceController =
  TextEditingController();

  final TextEditingController notesController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "تحديد السعر",
            style: TxtStyle.size20weight700Black,
          ),

          const SizedBox(height: 16),

          Text(
            "سعر الوحدة (جنيه مصري)",
            style: TxtStyle.size14weight400Black,
          ),

          const SizedBox(height: 10),

          secondAppTextField(
            hintTxt: '0,00',
            textEditingController: priceController,
          ),

          const SizedBox(height: 18),

          Text(
            "ملاحظات للتاجر (اختياري)",
            style: TxtStyle.size14weight400Black,
          ),

          const SizedBox(height: 10),

          secondAppTextField(
            hintTxt: 'مثال: سيتم التوريد خلال 5 ايام',
            textEditingController: notesController,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}