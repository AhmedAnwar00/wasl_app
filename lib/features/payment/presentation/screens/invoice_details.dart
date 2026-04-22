import 'package:flutter/material.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/features/payment/presentation/screens/payment_successful.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../orders/presesntation/screen/my_order.dart';

class InvoiceDetails extends StatelessWidget {
  const InvoiceDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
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
              padding: const EdgeInsets.only(top: 55,left:20,right:20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  InkWell(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder:(context)=>PaymentSuccessful()));
                    },
                    child:  Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height:24),

                  Text(
                    "تفاصيل الفاتوره",
                    style: TxtStyle.size20weight700White,
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "HGO-356",
                          style: TxtStyle.size16weight400White.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                  TextSpan(
                    text: "  ",
                  ),
                        TextSpan(
                          text: "طلب رقم",
                          style: TxtStyle.size16weight400White,
                        ),

                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [

                    /// الكارت الأول (المنتج)
                    Container(

                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorsManager.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [

                          /// المنتج
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("قمصان رجالية",
                              style: TxtStyle.size16weight700Black,
                              ),
                              Text("المنتج",
                              style: TxtStyle.size16weight400grey,
                              ),

                            ],
                          ),
                          SizedBox(height: 10),
                          Divider(),
                          SizedBox(height: 10),

                          /// الكمية
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("20 وحدة",
                                style: TxtStyle.size16weight700Black,
                              ),
                              Text("الكمية",
                                style: TxtStyle.size16weight400grey,
                              ),

                            ],
                          ),  SizedBox(height: 10),
                          Divider(),
                          SizedBox(height: 10),

                          /// الإجمالي
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "جنيه مصري",
                                    style: TxtStyle.size18weight700Blue,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "2600",
                                    style: TxtStyle.size18weight700Blue,
                                  ),


                                ],
                              ),
                              Text("الإجمالي",
                                style: TxtStyle.size16weight400grey,
                              ),

                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 18),

                    /// المورد
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorsManager.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("المورد", style: TxtStyle.size14weight400grey),
                          SizedBox(height: 8),
                          Text("مصنع الثياب الرجالية",
                          style: TxtStyle.size16weight700Black,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 22),

                    /// التنبيه
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorsManager.orange,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "بعد إتمام الدفع، سيتحول الطلب إلى حالة قيد الشحن وسيقوم المورد بالشحن.",
                        style: TxtStyle.size13weight400Brown,
                        textAlign: TextAlign.right,

                      ),
                    ),
                    SizedBox(height: 32,),
                    AppButton(buttonText: 'ادفع الآن',)

                  ],
                ),
              ),
            ),
          )

        ],
      ),
    );
  }
}
