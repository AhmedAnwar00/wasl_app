import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../logic/cubit.dart';
import '../../logic/states.dart';
import '../widget/supplier_search.dart';
import '../widget/suppliers_list.dart';

class SuppliersScreen extends StatelessWidget {
  const SuppliersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      SupplierCubit()..getSuppliers(),
      child: BlocConsumer<SupplierCubit,
          SupplierStates>(
        listener: (context, state) {
          if (state is SupplierErrorState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(
              SnackBar(
                content:
                Text(state.error),
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: state
            is SupplierLoadingState
                ? const Center(
              child:
              CircularProgressIndicator(),
            )
                : Column(
              children: [
                Container(
                  width: double
                      .infinity,
                  height: 150,
                  decoration:
                  BoxDecoration(
                    color: ColorsManager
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
                      left: 20,
                      right: 20,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .end,
                      children: [
                        Text(
                          "الموردين",
                          style: TxtStyle
                              .size20weight700White,
                        ),
                        const SizedBox(
                            height:
                            12),
                        SupplierSearch(),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                    height: 16),

                const Expanded(
                  child:
                  SuppliersList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}