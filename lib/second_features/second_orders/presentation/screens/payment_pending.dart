import 'package:flutter/material.dart';

import '../../../../features/home/presentation/screen/home_page.dart';
import '../../data/order_details_model.dart';
import '../widgets/merchant_info_section.dart';
import '../widgets/order_details_section.dart';
import '../widgets/order_steps_section.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

class PaymentPending extends StatelessWidget {
  final OrderDetailsModel model;

  const PaymentPending({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                width: double.infinity,
                height: 170,
                decoration: BoxDecoration(
                  color:
                  ColorsManager
                      .textFieldBorder,
                  borderRadius:
                  const BorderRadius.only(
                    bottomLeft:
                    Radius.circular(
                        30),
                    bottomRight:
                    Radius.circular(
                        30),
                  ),
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.only(
                    top: 50,
                    right: 20,
                    left: 20,
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .end,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const HomePage(),
                            ),
                          );
                        },
                        child:
                        const Icon(
                          Icons
                              .arrow_forward_ios_outlined,
                          color: Colors
                              .white,
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      Text(
                        model
                            .supplierName,
                        style: TxtStyle
                            .size20weight700White,
                      ),

                      const SizedBox(
                          height: 10),

                      Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal:
                          10,
                          vertical: 4,
                        ),
                        decoration:
                        BoxDecoration(
                          color:
                          const Color(
                              0xffEDE9FE),
                          borderRadius:
                          BorderRadius.circular(
                              14),
                        ),
                        child: const Text(
                          "انتظار الدفع",
                          style:
                          TextStyle(
                            fontSize:
                            12,
                            color: Color(
                                0xff8B5CF6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                child:
                SingleChildScrollView(
                  padding:
                  const EdgeInsets.only(
                    bottom: 150,
                    top: 20,
                  ),
                  child: Column(
                    children: [
                      MerchantInfoSection(
                        model:
                        model,
                      ),

                      OrderDetailsSection(
                        model:
                        model,
                      ),

                      Container(
                        height: 80,
                        width: double.infinity,
                        margin:
                        const EdgeInsets.symmetric(
                          horizontal:
                          16,
                          vertical: 10,
                        ),
                        padding:
                        const EdgeInsets.all(
                            16),
                        decoration:
                        BoxDecoration(
                          color: Colors
                              .white,
                          borderRadius:
                          BorderRadius.circular(
                              10),
                          border:
                          Border.all(
                            color: ColorsManager
                                .textFieldBorder,
                          ),
                        ),
                        child: Row(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "جنيه مصري",
                                  style: TxtStyle
                                      .size18weight700Blue,
                                ),
                                const SizedBox(
                                    width:
                                    6),
                                Text(
                                  model
                                      .totalAmount
                                      .toString(),
                                  style: TxtStyle
                                      .size18weight700Blue,
                                ),
                              ],
                            ),

                            const Spacer(),

                            Text(
                              "المبلغ الإجمالي",
                              style: TxtStyle
                                  .size14weight400grey,
                            ),
                          ],
                        ),
                      ),

                      OrderStepsSection(
                        model:
                        model,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              child: Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                decoration:
                BoxDecoration(
                  color:
                  const Color(
                      0xffFFF8E7),
                  borderRadius:
                  BorderRadius.circular(
                      24),
                  border:
                  Border.all(
                    color:
                    const Color(
                        0xffF7D26A),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons
                          .access_time_rounded,
                      color: Color(
                          0xffF59E0B),
                      size: 28,
                    ),
                    const SizedBox(
                        height: 8),
                    Text(
                      "بانتظار دفع التاجر",
                      style: TxtStyle
                          .size14weight700Red,
                    ),
                    const SizedBox(
                        height: 6),
                    Text(
                      "سيتم إشعارك عند اكتمال الدفع",
                      style: TxtStyle
                          .size12weight400Orange,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}