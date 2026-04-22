import 'package:flutter/material.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

class ProductSearch extends StatelessWidget {
  const ProductSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 43,
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        textAlign: TextAlign.end,
        decoration: InputDecoration(
          hintText: "ابحث عن منتجاتك",
          hintStyle: TxtStyle.size16weight400grey,
          border: InputBorder.none,
          suffixIcon: Image.asset("assets/icons/search.png"),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 35,
            minHeight: 35,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}