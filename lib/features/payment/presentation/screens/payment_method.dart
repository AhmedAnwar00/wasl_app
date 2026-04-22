import 'package:flutter/material.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/features/payment/presentation/screens/payment_successful.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import 'invoice_details.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F4F7),
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔷 Header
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
                padding: const EdgeInsets.only(top: 55, left: 20, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text("طريقة الدفع",
                        style: TxtStyle.size20weight700White),
                    Text("اختر وسيلة الدفع المناسبة",
                        style: TxtStyle.size16weight400White),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔷 المبلغ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("المبلغ المستحق",
                        style: TxtStyle.size14weight400grey),

                    const SizedBox(height: 6),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("جنيه مصري",
                            style: TxtStyle.size18weight700Blue),
                        const SizedBox(width: 6),
                        Text("2600",
                            style: TxtStyle.size18weight700Blue),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Text("قمصان رجالي - 20 وحدة",
                        style: TxtStyle.size14weight400grey),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 🔷 العنوان
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text("اختر وسيلة الدفع",
                    style: TxtStyle.size16weight700Black),
              ),
            ),

            const SizedBox(height: 12),

            /// 💳 بطاقة بنكية
            _paymentItem(
              index: 0,
              title: "بطاقة بنكية",
              subtitle: "فيزا / ماستركارد / مدى",
              image: Image.asset("assets/images/credit_card.png"),
            ),

            const SizedBox(height: 12),

            /// 🏦 تحويل بنكي
            _paymentItem(
              index: 1,
              title: "تحويل بنكي",
              subtitle: "تحويل مباشر من حسابك البنكي",
              image: Image.asset("assets/images/account_balance.png"),
            ),

            /// 🔥 يظهر عند اختيار البطاقة
            if (selectedIndex == 0) ...[

              const SizedBox(height: 16),

              /// 💳 بيانات البطاقة
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [

                      Text("بيانات البطاقة",
                          style: TxtStyle.size16weight700Black),

                      const SizedBox(height: 16),

                      Text("رقم البطاقة",
                          style: TxtStyle.size14weight400grey),

                      const SizedBox(height: 6),

                      TextField(
                        decoration: InputDecoration(
                          hintText: "XXXX XXXX XXXX XXXX",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("CVV",
                                    style: TxtStyle.size14weight400grey),
                                const SizedBox(height: 6),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "XXX",
                                    border: OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("تاريخ الانتهاء",
                                    style: TxtStyle.size14weight400grey),
                                const SizedBox(height: 6),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "MM/YY",
                                    border: OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔵 زر تأكيد الدفع
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: InkWell(onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> PaymentSuccessful()));
      },

          child: AppButton(buttonText: 'تأكيد الدفع',)),
    ),

              const SizedBox(height: 20),
            ],

            /// 🔷 Footer
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check, color: Colors.green, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    "جميع المدفوعات مشفرة وآمنة",
                    style: TxtStyle.size14weight400grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// =========================
  Widget _paymentItem({
    required int index,
    required String title,
    required String subtitle,
    required Widget image,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selectedIndex == index
                  ? ColorsManager.textFieldBorder
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: Row(
            children: [

              Icon(
                selectedIndex == index
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: ColorsManager.textFieldBorder,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(title,
                        style: TxtStyle.size14weight700Black),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: TxtStyle.size14weight400grey),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              Container(
                width: 40,
                height: 40,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: ColorsManager.backGround,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: image,
              ),
            ],
          ),
        ),
      ),
    );
  }
}