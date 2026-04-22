import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../logic/cubit.dart';
import '../../logic/states.dart';
import '../screen/supplier_details.dart';

class SuppliersList extends StatelessWidget {
  const SuppliersList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupplierCubit, SupplierStates>(
      builder: (context, state) {
        var cubit = SupplierCubit.get(context);

        if (cubit.supplierModel == null ||
            cubit.supplierModel!
                .listOfData.isEmpty) {
          return const Center(
            child: Text(
              "لا يوجد موردين",
            ),
          );
        }

        return ListView.builder(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          itemCount: cubit
              .supplierModel!
              .listOfData
              .length,
          itemBuilder:
              (context, index) {
            final supplier = cubit
                .supplierModel!
                .listOfData[index];

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                        SupplierDetails(
                          supplier:
                          supplier,
                        ),
                  ),
                );
              },
              child: Container(
                margin:
                const EdgeInsets.only(
                  bottom: 12,
                ),
                padding:
                const EdgeInsets.all(
                    16),
                decoration:
                BoxDecoration(
                  color:
                  ColorsManager
                      .white,
                  borderRadius:
                  BorderRadius.circular(
                      14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons
                          .arrow_back_outlined,
                      color: ColorsManager
                          .moreGrey,
                    ),

                    const Spacer(),

                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .end,
                      children: [
                        Text(
                          supplier
                              .businessName,
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            4),

                        Row(
                          mainAxisSize:
                          MainAxisSize
                              .min,
                          children: [
                            Text(
                              "${supplier.city} - ${supplier.activityType}",
                              style: TxtStyle
                                  .size14weight400grey,
                            ),

                            const SizedBox(
                                width:
                                4),

                            Icon(
                              Icons
                                  .location_on_outlined,
                              size:
                              16,
                              color:
                              ColorsManager.moreGrey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}