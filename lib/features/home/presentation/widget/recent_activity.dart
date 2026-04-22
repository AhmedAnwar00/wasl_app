import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';

class RecentActivities extends StatelessWidget {
  const RecentActivities({super.key});

  Widget activityItem({
    required String title,
    required String subtitle,
    required String quantity,
    required String status,
    required Color statusColor,
    required String time,
  }) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: "regular",
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                Text(
                  time,
                  style: TxtStyle.size14weight400grey,
                ),
              ],
            ),

            const Spacer(),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title, style: TxtStyle.size16weight400black),
                const SizedBox(height: 4),
                Text(subtitle, style: TxtStyle.size14weight400grey),
                const SizedBox(height: 4),
                Text(quantity, style: TxtStyle.size14weight400grey),
              ],
            ),
          ],
        ),

        const SizedBox(height: 5),
        const Divider(),
        const SizedBox(height: 5),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final activities = [
      {
        "title": "قماش قطن مصري",
        "subtitle": "مصنع الأقمشة الحديث",
        "quantity": "الكمية: 300",
        "status": "قيد المراجعة",
        "statusColor": ColorsManager.red,
        "time": "منذ 4 يوم",
      },
      {
        "title": "تيشيرتات رجالي",
        "subtitle": "مصنع الملابس الجاهزة",
        "quantity": "الكمية: 250",
        "status": "قيد الشحن",
        "statusColor": ColorsManager.textFieldBorder,
        "time": "منذ 6 يوم",
      },
      {
        "title": "تيشيرتات رجالي",
        "subtitle": "مصنع الملابس الجاهزة",
        "quantity": "الكمية: 250",
        "status": "قيد الشحن",
        "statusColor": ColorsManager.textFieldBorder,
        "time": "منذ 6 يوم",
      },
    ];

    return ListView.builder(
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final item = activities[index];

        return activityItem(
          title: item["title"] as String,
          subtitle: item["subtitle"] as String,
          quantity: item["quantity"] as String,
          status: item["status"] as String,
          statusColor: item["statusColor"] as Color,
          time: item["time"] as String,
        );
      },
    );
  }
}