import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/Product_ pricing_button.dart';
import '../../../../features/home/presentation/screen/home_page.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';

import '../../logic/order_details_cubit.dart';
import '../../logic/order_details_states.dart';
import '../widgets/merchant_info_section.dart';
import '../widgets/order_details_section.dart';
import '../widgets/order_steps_section.dart';

class MerchantData extends StatelessWidget {
  final String orderId;

  const MerchantData({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      OrderDetailsCubit()..getOrderDetails(orderId),

      child: BlocBuilder<
          OrderDetailsCubit,
          OrderDetailsState>(
        builder: (context, state) {
          if (state is OrderDetailsLoading) {
            return const Scaffold(
              body: Center(
                child:
                CircularProgressIndicator(),
              ),
            );
          }

          if (state is OrderDetailsError) {
            return Scaffold(
              body: Center(
                child: Text(state.message),
              ),
            );
          }

          if (state is OrderDetailsSuccess) {
            final model = state.order;

            return Scaffold(
              backgroundColor:
              const Color(0xffF5F6FA),

              body: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 170,
                        decoration:
                        BoxDecoration(
                          color: ColorsManager
                              .textFieldBorder,
                          borderRadius:
                          const BorderRadius
                              .only(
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
                                      builder:
                                          (_) =>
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
                                  vertical:
                                  4,
                                ),
                                decoration:
                                BoxDecoration(
                                  color:
                                  const Color.fromRGBO(
                                    255,
                                    235,
                                    201,
                                    1,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(
                                      14),
                                ),
                                child: Text(
                                  model.status,
                                  style:
                                  const TextStyle(
                                    fontSize:
                                    12,
                                    color:
                                    Color.fromRGBO(
                                      187,
                                      77,
                                      0,
                                      1,
                                    ),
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
                            bottom: 130,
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
                        const EdgeInsets.all(
                            14),
                        decoration:
                        BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                              24),
                        ),
                        child: Center(
                          child:
                          ProductpricingButton(
                            buttonText:
                            'تسعير المنتج',
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}