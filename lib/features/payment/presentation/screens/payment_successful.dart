import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/features/home/presentation/screen/home_page.dart';
import '../../../../core/utils/txt_manager.dart';
import 'invoice_details.dart';

class PaymentSuccessful extends StatelessWidget {
  const PaymentSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 16),
          child: Column(
            children: [

              /// ✅ الجزء العلوي
              Image.asset("assets/icons/ok.png", width: 45, height: 45),

              const SizedBox(height: 16),

              Text(
                "تم الدفع بنجاح",
                style: TxtStyle.size26weight400blue,
              ),

              const SizedBox(height: 8),

              Text(
                "جاري تجهيز طلبك للشحن",
                style: TxtStyle.size14weight400grey,
              ),

              const SizedBox(height: 16),

              /// 📦 الكونتينر
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    buildRow("HGO-356", "رقم الطلب"),
                    buildRow("قمصان رجالية", "المنتج"),
                    buildRow("20 وحدة", "الكميه"),
                    buildRow(
                      "2600 جنيه مصري",
                      "الاجمالى",
                      isHighlight: true,
                    ),
                    buildRow("بطاقة بنكية", "وسيله الدفع"),
                    buildRow("22/3/2026", "وقت الدفع", isLast: true),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// 🔘 زرار
              InkWell(onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> InvoiceDetails()));

              },
                  child: AppButton(buttonText: 'عرض تفاصيل الطلب',)),

              const SizedBox(height: 24),

              /// 🔙 العودة
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));

                },
                child:  Text(
                  "العودة للرئيسية",
                  style: TxtStyle.size16weight700Blue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Widget للصفوف
  Widget buildRow(
      String value,
      String title, {
        bool isHighlight = false,
        bool isLast = false,
      }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
          bottom: BorderSide(
            color: Colors.grey.withOpacity(0.3),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          /// 👈 القيمة (شمال)
          Directionality(
            textDirection: TextDirection.ltr, // 🔥 أهم سطر
            child: isHighlight
                ? RichText(
              text: TextSpan(
                children: [
                   TextSpan(
                    text: "2600 ",
                    style: TxtStyle.size16weight700Blue
                  ),
                  TextSpan(
                    text: "جنيه مصري",
                    style: TxtStyle.size16weight700Blue
                  ),
                ],
              ),
            )
                : value.contains("وحدة")
                ? RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value.split(" ")[0] + " ",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                  TextSpan(
                    text: "وحدة",
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.7),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
                : Text(
              value,
              style: TextStyle(
                color: ColorsManager.black,
                fontSize: 16,
              ),
            ),
          ),

          /// 👉 العنوان (يمين)
          Text(
            title,
            style: TxtStyle.size16weight400grey,
          ),
        ],
      ),
    );
  }
}