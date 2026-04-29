import 'package:flutter/material.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

class SecondStatsWidgets extends StatelessWidget {
  const SecondStatsWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Expanded(
          child: _buildCard(
            number: "3",
            title: "منتجاتي",
          ),
        ),

        Expanded(
          child: _buildCard(
            number: "3",
            title: "طلبات جارية",
          ),
        ),

        Expanded(
          child: _buildCard(
            number: "1",
            title: "طلبات جديدة",
          ),
        ),
      ],
    );
  }

  Widget _buildCard({
    required String number,
    required String title,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            number,
            style: TxtStyle.size18weight700Black,
          ),

          const SizedBox(height: 6),

          Text(
            title,
            textAlign: TextAlign.center,
            style: TxtStyle.size14weight400grey,
          ),
        ],
      ),
    );
  }
}
