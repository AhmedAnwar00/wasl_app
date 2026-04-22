import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/second_features/products/logic/product_add_cubit.dart';
import 'package:wasl_app/second_features/products/logic/product_add_states.dart';
import 'package:wasl_app/second_features/products/presentation/screens/success_product_adding.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../widgets/pricing_section.dart';
import '../widgets/product_info_section.dart';
import 'my_products.dart';

class ProductAdd extends StatefulWidget {
  const ProductAdd({super.key});

  @override
  State<ProductAdd> createState() =>
      _ProductAddState();
}

class _ProductAddState
    extends State<ProductAdd> {
  final TextEditingController
  nameController =
  TextEditingController();

  final TextEditingController
  descController =
  TextEditingController();

  final TextEditingController
  priceController =
  TextEditingController();

  final TextEditingController
  minQtyController =
  TextEditingController();

  final TextEditingController
  qtyController =
  TextEditingController();

  String selectedCategory =
      "أقمشة";

  @override
  Widget build(
      BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductAddCubit(),
      child: BlocConsumer<
          ProductAddCubit,
          ProductAddStates>(
        listener:
            (context, state) {
          if (state
          is ProductAddSuccessState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                    SuccessProductAdding(),
              ),
            );
          }

          if (state
          is ProductAddErrorState) {
            ScaffoldMessenger.of(
                context)
                .showSnackBar(
              SnackBar(
                content: Text(
                    state.error),
              ),
            );
          }
        },
        builder:
            (context, state) {
          var cubit =
          ProductAddCubit.get(
              context);

          return Scaffold(
            body: Column(
              children: [
                Container(
                  width:
                  double.infinity,
                  height: 150,
                  decoration:
                  BoxDecoration(
                    color:
                    ColorsManager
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
                                const MyProducts(),
                              ),
                            );
                          },
                          child:
                          const Icon(
                            Icons
                                .arrow_forward_ios_outlined,
                            size: 24,
                            color: Colors
                                .white,
                          ),
                        ),
                        const SizedBox(
                            height:
                            24),
                        Text(
                          "إضافة منتج جديد",
                          style: TxtStyle
                              .size20weight700White,
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child:
                  ListView(
                    children: [
                      ProductInfoSection(
                        nameController:
                        nameController,
                        descController:
                        descController,
                        selectedCategory:
                        selectedCategory,
                        onCategorySelected:
                            (value) {
                          setState(
                                  () {
                                selectedCategory =
                                    value;
                              });
                        },
                      ),

                      PricingSection(
                        priceController:
                        priceController,
                        minQtyController:
                        minQtyController,
                        qtyController:
                        qtyController,
                      ),

                      Padding(
                        padding:
                        const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 18,
                        ),
                        child:
                        InkWell(
                          onTap: () {
                            cubit
                                .addProduct(
                              name:
                              nameController
                                  .text,
                              description:
                              descController
                                  .text,
                              availableQuantity:
                              int.parse(
                                  qtyController
                                      .text),
                              minimumOrder:
                              int.parse(
                                  minQtyController
                                      .text),
                              activityType:
                              "Fabrics",
                              price: double.parse(
                                  priceController
                                      .text),
                            );
                          },
                          child: state
                          is ProductAddLoadingState
                              ? const Center(
                            child:
                            CircularProgressIndicator(),
                          )
                              : AppButton(
                            buttonText:
                            'إضافة المنتج',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}