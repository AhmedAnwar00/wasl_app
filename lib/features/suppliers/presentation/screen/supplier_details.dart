import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/features/suppliers/data/supplier_model.dart';
import 'package:wasl_app/features/suppliers/presentation/screen/new_order_supplier.dart';
import 'package:wasl_app/features/suppliers/presentation/screen/suppliers_screen.dart';

import '../../../../core/utils/color_manager.dart';

class SupplierDetails extends StatelessWidget {
  final SupplierData supplier;

  const SupplierDetails({
    super.key,
    required this.supplier,
  });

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
                color: ColorsManager
                    .textFieldBorder,
                borderRadius:
                const BorderRadius.only(
                  bottomLeft:
                  Radius.circular(30),
                  bottomRight:
                  Radius.circular(30),
                ),
              ),
              child: Padding(
                padding:
                const EdgeInsets.only(
                  top: 50,
                  left: 20,
                  right: 20,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },
                      child: const Icon(
                        Icons
                            .arrow_forward_ios_outlined,
                        size: 24,
                        color:
                        Colors.white,
                      ),
                    ),
                    const SizedBox(
                        height: 24),
                    Text(
                      "تفاصيل المورد",
                      style: TxtStyle
                          .size20weight700White,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
                height: 18),

            Container(
              padding:
              const EdgeInsets.all(
                  16),
              margin:
              const EdgeInsets.all(
                  12),
              decoration:
              BoxDecoration(
                color: ColorsManager
                    .white,
                borderRadius:
                BorderRadius.circular(
                    12),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .end,
                children: [
                  Text(
                    supplier
                        .businessName,
                    style: TxtStyle
                        .size20weight700Black,
                  ),

                  const SizedBox(
                      height:
                      10),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .end,
                    children: [
                      Text(
                        supplier.city,
                        style: TxtStyle
                            .size14weight400grey,
                      ),
                      const SizedBox(
                          width:
                          4),
                      const Icon(
                        Icons
                            .location_on_outlined,
                        size: 14,
                        color:
                        Colors.grey,
                      ),
                    ],
                  ),

                  const SizedBox(
                      height:
                      10),

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal:
                      12,
                      vertical:
                      5,
                    ),
                    decoration:
                    BoxDecoration(
                      color: ColorsManager
                          .lightGrey,
                      borderRadius:
                      BorderRadius.circular(
                          18),
                    ),
                    child: Text(
                      supplier
                          .activityType,
                      style: TxtStyle
                          .size14weight400Blue,
                    ),
                  ),

                  const SizedBox(
                      height:
                      12),

                  Text(
                    supplier
                        .businessDescription,
                    textAlign:
                    TextAlign.right,
                    style: TxtStyle
                        .size14weight400grey,
                  ),
                ],
              ),
            ),

            Container(
              margin:
              const EdgeInsets.all(
                  12),
              padding:
              const EdgeInsets.all(
                  16),
              decoration:
              BoxDecoration(
                color: ColorsManager
                    .white,
                borderRadius:
                BorderRadius.circular(
                    12),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .end,
                children: [
                  Text(
                    "معلومات التواصل",
                    style: TxtStyle
                        .size20weight700Black,
                  ),

                  const SizedBox(
                      height:
                      18),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .end,
                    children: [
                      Text(
                        supplier
                            .phoneNumber,
                        style: TxtStyle
                            .size14weight400Pencil,
                      ),
                      const SizedBox(
                          width:
                          8),
                      Icon(
                        Icons
                            .phone_outlined,
                        color:
                        ColorsManager
                            .blue,
                      ),
                    ],
                  ),

                  const SizedBox(
                      height:
                      18),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .end,
                    children: [
                      Text(
                        supplier.email,
                        style: TxtStyle
                            .size14weight400grey,
                      ),
                      const SizedBox(
                          width:
                          8),
                      Icon(
                        Icons
                            .email_outlined,
                        color:
                        ColorsManager
                            .blue,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding:
              const EdgeInsets.all(
                  16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) =>
                          NewOrderSupplier(
                            supplier:
                            supplier,
                          ),
                    ),
                  );
                },
                child: AppButton(
                  buttonText:
                  "إنشاء طلب من هذا المورد",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}