import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';

class ProductpricingButton extends StatelessWidget {
  final String buttonText;
  final IconData? icon;

  const ProductpricingButton({
    super.key,
    required this.buttonText,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 246,
      height: 48,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ColorsManager.textFieldBorder,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              buttonText,
              style: TxtStyle.size16weight700white,
            ),
            if (icon != null) ...[
              const SizedBox(width: 10),
              Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
            ],
          ],
        ),
      ),
    );
  }
}