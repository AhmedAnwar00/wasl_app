import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/second_features/products/presentation/screens/product_add.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../logic/cubit.dart';
import '../../logic/states.dart';
import '../widgets/product_item.dart';
import '../widgets/product_search.dart';

class MyProducts extends StatelessWidget {
  const MyProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyProductsCubit()..getProducts(),
      child: BlocBuilder<MyProductsCubit, MyProductsStates>(
        builder: (context, state) {
          var cubit = MyProductsCubit.get(context);

          return Scaffold(
            body: Column(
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
                      top: 50,
                      left: 20,
                      right: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "منتجاتى",
                          style: TxtStyle.size20weight700White,
                        ),
                        const SizedBox(height: 12),
                        ProductSearch(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 23),

                Padding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductAdd(),
                        ),
                      );
                    },
                    child: AppButton(
                      buttonText: 'إضافة منتج',
                      icon: Icons.add,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                if (state is MyProductsLoadingState)
                  const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (state is MyProductsErrorState)
                  Expanded(
                    child: Center(
                      child: Text(state.error),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      itemCount:
                      cubit.productModel?.listOfData.length ?? 0,
                      itemBuilder: (context, index) {
                        var product =
                        cubit.productModel!.listOfData[index];

                        return ProductItem(
                          id: product.id,
                          title: product.name,
                          category: product.activityType,
                          price:
                          "${product.price} جنيه مصري",
                          minQty:
                          "${product.minimumOrder} وحدة",
                          availableQty:
                          "${product.availableQuantity}",
                          progress: 0.5,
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
}