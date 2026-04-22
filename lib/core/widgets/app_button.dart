import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';

class AppButton extends StatelessWidget {
  final String buttonText;
  final IconData? icon;


  const AppButton({super.key,
    required this.buttonText,
    this.icon,


   });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorsManager.textFieldBorder,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(buttonText,
            style: TxtStyle.size16weight700white
            ),
            if (icon != null) ...[
              SizedBox(width: 6),
              Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
            ]
          ],
        ),
      ),

    );
  }
}
