import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';
import 'package:wasl_app/core/widgets/app_button.dart';
import 'package:wasl_app/features/home/logic/cubit.dart';
import 'package:wasl_app/features/home/logic/states.dart';
import 'package:wasl_app/features/home/presentation/widget/stats_widget.dart';

import '../../../suppliers/presentation/screen/suppliers_screen.dart';
import '../widget/recent_activity.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      HomeCubit()..getProfile(),
      child: BlocConsumer<HomeCubit,
          HomeStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit =
          HomeCubit.get(context);

          return Scaffold(
            body: state
            is HomeLoadingState
                ? const Center(
              child:
              CircularProgressIndicator(),
            )
                : Stack(
              children: [
                Container(
                  width: double
                      .infinity,
                  height: 160,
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
                    const EdgeInsets.symmetric(
                      vertical:
                      55,
                      horizontal:
                      20,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .end,
                      children: [
                        Text(
                          "مرحباً",
                          style: TxtStyle
                              .size16weight400White,
                        ),
                        const SizedBox(
                            height:
                            4),
                        Text(
                          cubit
                              .profileModel
                              ?.data
                              ?.email ??
                              "",
                          style: TxtStyle
                              .size18weight700White,
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding:
                  const EdgeInsets.only(
                    top: 135,
                    left: 16,
                    right: 16,
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .end,
                    children: [
                      StatsWidget(
                        shippingCount:
                        5,
                        reviewCount:
                        9,
                        monthlyOrders:
                        23,
                      ),

                      const SizedBox(
                          height:
                          24),

                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                              const SuppliersScreen(),
                            ),
                          );
                        },
                        child:
                        AppButton(
                          buttonText:
                          "طلب جديد من مورد",
                          icon: Icons
                              .add,
                        ),
                      ),

                      const SizedBox(
                          height:
                          24),

                      Text(
                        "آخر النشاطات",
                        style: TxtStyle
                            .size18weight700Blue,
                      ),

                      const Expanded(
                        child:
                        RecentActivities(),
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