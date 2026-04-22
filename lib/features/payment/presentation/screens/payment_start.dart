import 'package:flutter/material.dart';
import 'package:wasl_app/features/payment/presentation/screens/payment_method.dart';
import 'package:wasl_app/features/suppliers/presentation/screen/order_success.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../suppliers/presentation/screen/order_details.dart';

class payment_start extends StatelessWidget {
  const payment_start({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: ColorsManager.textFieldBorder,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 50,left:20 ,right:20 ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    InkWell(onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> OrderDetails()));

                    },
                      child: Icon(
                        Icons.arrow_forward_ios_outlined,
                        size: 24,
                        color: Colors.white
                        ,
                      ),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    Text("تفاصيل الطلب",
                      style: TxtStyle.size20weight700White,
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 18,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [

                  /// 🔷 الكارد الأول (رقم الطلب)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// 👈 الشمال (الحالة)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: ColorsManager.backGround,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "بانتظار الدفع",
                                style: TxtStyle.size12weight400Blue,
                              ),
                            ),

                            /// 👉 اليمين (البيانات)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("رقم الطلب", style: TxtStyle.size18weight400Blue),
                                const SizedBox(height: 4),
                                Text("HGO-356", style: TxtStyle.size18weight700Black),
                                const SizedBox(height: 8),
                                Text(
                                  "الأحد 22 فبراير 2026 - 14:20",
                                  style: TxtStyle.size14weight400grey,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 🔷 الكارد التاني (قبول المورد + السعر)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorsManager.textFieldBorder),
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        /// العنوان + أيقونة
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "!قبل المورد طلبك",
                              style: TxtStyle.size14weight700Black,
                            ),
                            const SizedBox(width: 8),
                            Image.asset("assets/icons/accept_order.png",color: ColorsManager.textFieldBorder),



                          ],
                        ),

                        const SizedBox(height: 8),

                        /// الوصف
                        Text(
                          "أكمل عملية الدفع لبدء الشحن",
                          style: TxtStyle.size14weight400Black,
                        ),

                        const SizedBox(height: 16),

                        /// السعر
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
                            Text(
                              "المبلغ الإجمالي",
                              style: TxtStyle.size14weight400grey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: InkWell(onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> PaymentMethod()));

              },

                  child: AppButton(buttonText: 'ادفع الآن')),
            ),
            SizedBox(height: 24),



            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Text(
                      "مراحل الطلب",
                      style: TxtStyle.size20weight700Black,
                    ),

                    SizedBox(height: 20),

                    /// تم ارسال الطلب
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("تم ارسال الطلب",
                          style: TxtStyle.size14weight400Black,
                        ),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: ColorsManager.textFieldBorder,
                          child: Icon(Icons.inventory_2_outlined,color: Colors.white,size: 18),
                        ),
                      ],
                    ),

                    SizedBox(height: 36),

                    /// قيد المراجعة
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text("قيد المراجعة",
                              style: TxtStyle.size14weight400Black,
                            ),
                            Text(
                              "الحالة الحالية",
                              style: TxtStyle.size12weight400Blue,
                            ),
                          ],
                        ),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: ColorsManager.textFieldBorder,
                          child: Icon(Icons.sync,color: Colors.white,size: 18),
                        ),
                      ],
                    ),

                    SizedBox(height: 36),

                    /// بانتظار الدفع
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("بانتظار الدفع",
                          style: TxtStyle.size14weight400grey,
                        ),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.grey.shade300,
                          child: Icon(Icons.payment,color: ColorsManager.moreLightGrey,size: 18),
                        ),
                      ],
                    ),

                    SizedBox(height: 36),

                    /// تم الدفع
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("تم الدفع",
                          style: TxtStyle.size14weight400grey,
                        ),
                        SizedBox(width: 10),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: ColorsManager.moreLightGrey,
                          child: Icon(Icons.check,color: Colors.grey,size: 18),
                        ),
                      ],
                    ),
                    SizedBox(height: 36),
                    /// قيد الشحن
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("قيد الشحن"),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: ColorsManager.moreLightGrey,
                          child: Icon(Icons.local_shipping,color: Colors.grey,size: 18),
                        ),
                      ],
                    ),

                    SizedBox(height: 36),

                    /// تم الاستلام
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("تم الاستلام"),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: ColorsManager.moreLightGrey,
                          child: Icon(Icons.handshake,color: Colors.grey,size: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "تفاصيل الطلب",
                      style: TxtStyle.size20weight700Black,
                    ),
                    SizedBox(height: 20),
                    Text("المنتج",style: TxtStyle.size14weight400Pencil),
                    Text("تيشيرتات قطن",
                      style: TxtStyle.size14weight400Black,
                    ),
                    SizedBox(height: 12),
                    Text("تفاصيل اضافية",style: TxtStyle.size14weight400Pencil),
                    Text("تيشيرتات قطن ابيض مقاس لارج",
                      style: TxtStyle.size14weight400Black,
                    ),
                    SizedBox(height: 12),
                    Text("عنوان الاستلام",style: TxtStyle.size14weight400grey),
                    Text("القاهرة، شارع عباس، مبني 23",
                      style: TxtStyle.size14weight400Black,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "بيانات المورد",
                      style: TxtStyle.size20weight700Black,
                    ),
                    SizedBox(height: 22),
                    Text(
                      "مصنع النور للأقمشة",
                      style: TxtStyle.size14weight700Black,
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("القاهرة",
                          style: TxtStyle.size14weight400grey,
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.location_on_outlined),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("01077885624",
                          style: TxtStyle.size14weight400Pencil,
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.phone_outlined),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("shop2@gmail.com",
                          style: TxtStyle.size14weight400Pencil,
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.email_outlined),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
