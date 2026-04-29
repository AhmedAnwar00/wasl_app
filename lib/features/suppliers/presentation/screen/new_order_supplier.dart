import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/core/widgets/app_txt_field.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../data/supplier_model.dart';
import '../../data/order_request_model.dart';
import '../../logic/order_cubit.dart';
import '../../logic/order_state.dart';
import 'order_success.dart';

class NewOrderSupplier extends StatelessWidget {
  final SupplierData supplier;

  NewOrderSupplier({
    super.key,
    required this.supplier,
  });

  final TextEditingController productName = TextEditingController();
  final TextEditingController quantityEnter = TextEditingController();
  final TextEditingController details = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrderCubit(),
      child: Builder(
        builder: (context) {
          return BlocListener<OrderCubit, OrderState>(
            listener: (context, state) {

              if (state is CreateOrderSuccess) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderSuccess(
                      orderData: state.orderData,
                    ),
                  ),
                );
              }

              if (state is CreateOrderError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("حصل خطأ ❌")),
                );
              }
            },

            child: Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Container(
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        color: ColorsManager.textFieldBorder,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: 50, left: 20, right: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const Icon(
                                Icons.arrow_forward_ios_outlined,
                                size: 24,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              "طلب جديد من مورد",
                              style: TxtStyle.size20weight700White,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [

                          Text(
                            "بيانات الطلب",
                            style: TxtStyle.size20weight700Black,
                          ),

                          const SizedBox(height: 16),

                          /// المورد
                          Text(
                            "المورد",
                            style: TxtStyle.size16weight400black,
                          ),
                          const SizedBox(height: 8),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                            child: Text(
                              supplier.businessName,
                              textAlign: TextAlign.right,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            "اسم المنتج",
                            style: TxtStyle.size16weight400black,
                          ),
                          const SizedBox(height: 8),

                          AppTxtField(
                            hintTxt: "مثال: قماش قطن مصري",
                            textEditingController: productName,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            "الكمية",
                            style: TxtStyle.size16weight400black,
                          ),
                          const SizedBox(height: 8),

                          AppTxtField(
                            hintTxt: "أدخل الكمية المطلوبة",
                            textEditingController: quantityEnter,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            "التفاصيل",
                            style: TxtStyle.size16weight400black,
                          ),
                          const SizedBox(height: 8),

                          AppTxtField(
                            hintTxt: "أدخل التفاصيل",
                            textEditingController: details,
                            maxLines: 2,
                          ),

                          const SizedBox(height: 12),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 18,
                            ),
                            decoration: BoxDecoration(
                              color: ColorsManager.lightMoreGrey,
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.end,
                              children: [
                                Text(
                                  "عنوان المتجر: القاهرة، شارع عباس، مبني 23",
                                  style: TxtStyle
                                      .size14weight400Pencil,
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.location_on_outlined,
                                  color: ColorsManager.blue,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          InkWell(
                            onTap: () {

                              if (quantityEnter.text.isEmpty) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                      content: Text("ادخل الكمية")),
                                );
                                return;
                              }

                              final quantity =
                              int.tryParse(quantityEnter.text);

                              if (quantity == null) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                      content: Text("الكمية غير صحيحة")),
                                );
                                return;
                              }

                              final model = OrderRequestModel(
                                supplierId: supplier.supplierId,
                                deliveryAddress: "القاهرة",
                                notes: "طلب من التطبيق",
                                items: [
                                  OrderItem(
                                    productId:
                                    "3026eaf8-b8c2-4d63-8f25-8477831ce3a4",
                                    quantity: quantity,
                                    details: details.text,
                                  ),
                                ],
                              );

                              context
                                  .read<OrderCubit>()
                                  .createOrder(model);
                            },
                            child: AppButton(
                              buttonText: "إرسال الطلب",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}