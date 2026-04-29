import 'package:flutter/material.dart';
import 'package:wasl_app/core/widgets/app_button.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../widgets/order_summary.dart';
import '../widgets/price_container.dart';

class PriceShow extends StatelessWidget {
  const PriceShow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              height: 170,
              decoration: BoxDecoration(
                color: ColorsManager.textFieldBorder,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 50,
                  right: 20,
                  left: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: Colors.white,
                      size: 20,
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "عرض السعر",
                      style: TxtStyle.size20weight700White,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "حدد سعرك وارسله للتاجر",
                      style: TxtStyle.size14weight400White,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// المحتوى
            const OrderSummary(),

            const SizedBox(height: 14),

            PriceContainer(),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppButton(
                buttonText: 'إرسال العرض للتاجر',
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}