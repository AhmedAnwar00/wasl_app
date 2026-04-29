import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/second_features/products/presentation/screens/success_product_updating.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/app_button.dart';

import '../../logic/update_product_cubit.dart';
import '../../logic/update_product_states.dart';

import '../../logic/delete_product_cubit.dart';
import '../../logic/delete_product_states.dart';

import '../widgets/deleteProductButton.dart';
import '../widgets/deleteProductDialog.dart';
import '../widgets/pricing_section.dart';
import '../widgets/product_info_section.dart';
import 'my_products.dart';

class ProductUpdate extends StatelessWidget {
  final String productId;

  ProductUpdate({
    super.key,
    required this.productId,
  });

  final TextEditingController
  priceController =
  TextEditingController();

  final TextEditingController
  qtyController =
  TextEditingController();

  final TextEditingController
  minQtyController =
  TextEditingController();

  final TextEditingController
  nameController =
  TextEditingController();

  final TextEditingController
  descController =
  TextEditingController();

  @override
  Widget build(
      BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              UpdateProductCubit(),
        ),
        BlocProvider(
          create: (context) =>
              DeleteProductCubit(),
        ),
      ],
      child: BlocListener<
          DeleteProductCubit,
          DeleteProductStates>(
        listener: (context, state) {
          if (state
          is DeleteProductSuccessState) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const MyProducts(),
              ),
            );
          }

          if (state
          is DeleteProductErrorState) {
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
        child: BlocConsumer<
            UpdateProductCubit,
            UpdateProductStates>(
          listener:
              (context, state) {
            if (state
            is UpdateProductSuccessState) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) =>
                      SuccessProductUpdating(),
                ),
              );
            }

            if (state
            is UpdateProductErrorState) {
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
            UpdateProductCubit.get(
                context);

            var deleteCubit =
            DeleteProductCubit.get(
                context);

            return Scaffold(
              body: Column(
                children: [
                  Container(
                    width: double.infinity,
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
                            "تفاصيل المنتج",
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
                          "أقمشة",
                          onCategorySelected:
                              (value) {},
                        ),

                        PricingSection(
                          priceController:
                          priceController,
                          qtyController:
                          qtyController,
                          minQtyController:
                          minQtyController,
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
                                  .updateProduct(
                                productId:
                                productId,
                                price: double.parse(
                                    priceController
                                        .text),
                                availableQuantity:
                                int.parse(
                                    qtyController
                                        .text),
                                minimumOrder:
                                int.parse(
                                    minQtyController
                                        .text),
                              );
                            },
                            child: state
                            is UpdateProductLoadingState
                                ? const Center(
                              child:
                              CircularProgressIndicator(),
                            )
                                : AppButton(
                              buttonText:
                              'تعديل المنتج',
                            ),
                          ),
                        ),

                        Padding(
                          padding:
                          const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 18,
                          ),
                          child:
                          DeleteProductButton(
                            onTap: () {
                              showDeleteProductSheet(
                                context,
                                    () {
                                  deleteCubit
                                      .deleteProduct(
                                    productId:
                                    productId,
                                  );
                                },
                              );
                            },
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
      ),
    );
  }
}