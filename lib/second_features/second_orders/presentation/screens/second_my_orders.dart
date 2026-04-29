import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/features/home/presentation/screen/home_page.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../data/supplier_order_model.dart';
import '../../logic/supplier_order_cubit.dart';
import '../../logic/supplier_order_states.dart';
import 'merchant_data.dart';




class SecondMyOrders extends StatelessWidget {
  const SecondMyOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      SupplierOrdersCubit()..getAllOrders(),
      child:
      BlocBuilder<SupplierOrdersCubit,
          SupplierOrdersStates>(
        builder: (context, state) {
          var cubit =
          SupplierOrdersCubit.get(
              context);

          return Scaffold(
            body: Column(
              children: [
                /// HEADER
                Container(
                  width:
                  double.infinity,
                  height: 150,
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
                    const EdgeInsets
                        .only(
                      top: 50,
                      left: 20,
                      right: 20,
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
                                    (context) =>
                                    HomePage(),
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
                            height:
                            24),
                        Text(
                          "الطلبات الواردة",
                          style: TxtStyle
                              .size20weight700White,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                    height: 18),

                /// FILTER
                Padding(
                  padding:
                  const EdgeInsets
                      .symmetric(
                      horizontal:
                      16),
                  child: Container(
                    padding:
                    const EdgeInsets
                        .all(6),
                    decoration:
                    BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(
                          25),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child:
                          filterButton(
                            context,
                            "المكتملة ${cubit.completedOrders.length}",
                            2,
                          ),
                        ),
                        Expanded(
                          child:
                          filterButton(
                            context,
                            "الحالية ${cubit.currentOrders.length}",
                            1,
                          ),
                        ),
                        Expanded(
                          child:
                          filterButton(
                            context,
                            "الجديدة ${cubit.pendingOrders.length}",
                            0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                    height: 12),

                /// BODY
                Expanded(
                  child: state
                  is SupplierOrdersLoadingState
                      ? const Center(
                    child:
                    CircularProgressIndicator(),
                  )
                      : cubit
                      .getCurrentList()
                      .isEmpty
                      ? const Center(
                    child: Text(
                        "لا توجد طلبات"),
                  )
                      : ListView
                      .builder(
                    itemCount: cubit
                        .getCurrentList()
                        .length,
                    itemBuilder:
                        (context,
                        index) {
                          return orderCard(
                            context,
                            cubit.getCurrentList()[index],
                          );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget filterButton(
      BuildContext context,
      String text,
      int index,
      ) {
    var cubit =
    SupplierOrdersCubit.get(
        context);

    return GestureDetector(
      onTap: () {
        cubit.changeTab(index);
      },
      child: Container(
        margin:
        const EdgeInsets.symmetric(
            horizontal: 4),
        padding:
        const EdgeInsets.symmetric(
            vertical: 10),
        decoration:
        BoxDecoration(
          color: cubit.currentTab ==
              index
              ? ColorsManager
              .textFieldBorder
              : Colors.transparent,
          borderRadius:
          BorderRadius.circular(
              22),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color:
              cubit.currentTab ==
                  index
                  ? Colors.white
                  : Colors.black,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget orderCard(
      BuildContext context,
      OrderData order,
      ) {
    String status = order.status ?? "";

    Color statusColor;
    Color bgColor;

    if (status == "Pending") {
      statusColor = const Color(0xffE58A1F);
      bgColor = const Color(0xffFFF1DE);
    } else if (status == "Shipping") {
      statusColor = const Color(0xff3B82F6);
      bgColor = const Color(0xffE8F1FF);
    } else if (status == "Processing") {
      statusColor = const Color(0xff8B5CF6);
      bgColor = const Color(0xffF1E9FF);
    } else {
      statusColor = const Color(0xff22C55E);
      bgColor = const Color(0xffEAFBF0);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      child: InkWell(
        onTap: () {
          print(order.id);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MerchantData(
                orderId:
                "2b5f6288-d995-42e0-927c-4ff250371a5a",
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius:
                      BorderRadius.circular(
                          20),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),

                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.end,
                    children: [
                      Text(
                        order.storeOwner?.name ??
                            "",
                        style: TxtStyle
                            .size22weight700blue,
                      ),
                      const SizedBox(
                          height: 4),
                      Text(
                        "طلب جديد",
                        style: TxtStyle
                            .size18weight400grey,
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Container(
                height: 1,
                color: Colors.grey.shade300,
              ),

              const SizedBox(height: 14),

              Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
                children: [
                  Text(
                    order.createdAt ?? "",
                    style: TxtStyle
                        .size14weight400grey,
                  ),
                  Text(
                    "${order.totalPrice ?? 0} جنيه مصري",
                    style: TxtStyle
                        .size16weight700blueTxt,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}