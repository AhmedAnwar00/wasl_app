import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/txt_manager.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_txt_field.dart';
import '../../../../../core/widgets/password_txt_field.dart';
import '../../../../../core/widgets/second_nav_bar.dart';
import '../../../../../features/auth/log_in/presentation/screen/log_in_screen.dart';
import '../../logic/supplier_register_cubit.dart';
import '../../logic/supplier_register_states.dart';

class SecondRegisterScreen extends StatelessWidget {
  SecondRegisterScreen({super.key});

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController phoneController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  final TextEditingController
  confirmPasswordController =
  TextEditingController();

  final TextEditingController cityController =
  TextEditingController();

  final TextEditingController descController =
  TextEditingController();

  Widget activityItem(
      BuildContext context,
      String text,
      ) {
    var cubit =
    SupplierRegisterCubit.get(
        context);

    bool isSelected = cubit
        .selectedActivities
        .contains(text);

    return GestureDetector(
      onTap: () {
        cubit.changeActivity(text);
      },
      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(
              0xffE8F1FF)
              : Colors.white,
          borderRadius:
          BorderRadius.circular(
              12),
        ),
        child: Text(
          text,
          style: isSelected
              ? TxtStyle
              .size14weight400Blue
              : TxtStyle
              .size14weight400Black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SupplierRegisterCubit(),
      child: BlocConsumer<
          SupplierRegisterCubit,
          SupplierRegisterStates>(
        listener: (context, state) {
          if (state
          is SupplierRegisterSuccessState) {
            ScaffoldMessenger.of(
                context)
                .showSnackBar(
              SnackBar(
                content: Text(
                    state.message),
              ),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const SecondNavBar(),
              ),
            );
          }

          if (state
          is SupplierRegisterErrorState) {
            ScaffoldMessenger.of(
                context)
                .showSnackBar(
              SnackBar(
                content:
                Text(state.error),
              ),
            );
          }
        },
        builder: (context, state) {
          var cubit =
          SupplierRegisterCubit.get(
              context);

          return Scaffold(
            body: Padding(
              padding:
              const EdgeInsets.only(
                left: 18,
                right: 18,
                top: 35,
              ),
              child:
              SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .end,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(
                                context);
                          },
                          child:
                          const Icon(
                            Icons
                                .arrow_forward_ios_outlined,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 6),

                    Text(
                      "إنشاء حساب مورد",
                      style: TxtStyle
                          .size29weight400blue,
                    ),

                    Text(
                      "أدخل بياناتك لانشاء حساب",
                      style: TxtStyle
                          .size16weight400grey,
                    ),

                    const SizedBox(
                        height: 26),

                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .end,
                      children: [
                        Text(
                          "اسم الشركه أو المصنع",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        AppTxtField(
                          hintTxt:
                          "أدخل الاسم",
                          textEditingController:
                          nameController,
                        ),

                        const SizedBox(
                            height:
                            12),

                        Text(
                          "رقم الهاتف",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        AppTxtField(
                          hintTxt:
                          "أدخل رقم هاتفك",
                          textEditingController:
                          phoneController,
                        ),

                        const SizedBox(
                            height:
                            12),

                        Text(
                          "البريد الإلكتروني",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        AppTxtField(
                          hintTxt:
                          "أدخل البريد الالكتروني",
                          textEditingController:
                          emailController,
                        ),

                        const SizedBox(
                            height:
                            12),

                        Text(
                          "كلمة المرور",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        PasswordTxtField(
                          hintTxt:
                          "أدخل كلمة المرور",
                          textEditingController:
                          passwordController,
                        ),

                        const SizedBox(
                            height:
                            12),

                        Text(
                          "تأكيد كلمة المرور",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        PasswordTxtField(
                          hintTxt:
                          "أعد ادخال كلمة المرور",
                          textEditingController:
                          confirmPasswordController,
                        ),

                        const SizedBox(
                            height:
                            16),

                        Text(
                          "نوع النشاط",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            10),

                        Wrap(
                          spacing:
                          10,
                          runSpacing:
                          10,
                          alignment:
                          WrapAlignment
                              .end,
                          children: [
                            activityItem(
                                context,
                                "أقمشة"),
                            activityItem(
                                context,
                                "ملابس جاهزة"),
                            activityItem(
                                context,
                                "ملابس رجالية"),
                            activityItem(
                                context,
                                "ملابس تقليدية"),
                            activityItem(
                                context,
                                "اكسسوارات"),
                          ],
                        ),

                        const SizedBox(
                            height:
                            16),

                        Text(
                          "المدينة",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        AppTxtField(
                          hintTxt:
                          "أدخل المدينة",
                          textEditingController:
                          cityController,
                        ),

                        const SizedBox(
                            height:
                            16),

                        Text(
                          "وصف النشاط",
                          style: TxtStyle
                              .size16weight400black,
                        ),

                        const SizedBox(
                            height:
                            5),

                        AppTxtField(
                          hintTxt:
                          "اكتب وصف لمنتجاتك",
                          textEditingController:
                          descController,
                          maxLines:
                          3,
                        ),

                        const SizedBox(
                            height:
                            20),

                        InkWell(
                          onTap: () {
                            cubit
                                .registerSupplier(
                              name:
                              nameController
                                  .text,
                              phone:
                              phoneController
                                  .text,
                              email:
                              emailController
                                  .text,
                              password:
                              passwordController
                                  .text,
                              confirmPassword:
                              confirmPasswordController
                                  .text,
                              city:
                              cityController
                                  .text,
                              description:
                              descController
                                  .text,
                            );
                          },
                          child: state
                          is SupplierRegisterLoadingState
                              ? const Center(
                            child:
                            CircularProgressIndicator(),
                          )
                              : AppButton(
                            buttonText:
                            "إنشاء الحساب",
                          ),
                        ),

                        const SizedBox(
                            height:
                            20),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                          children: [
                            InkWell(
                              onTap:
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                        LogInScreen(),
                                  ),
                                );
                              },
                              child:
                              Text(
                                "تسجيل الدخول",
                                style: TxtStyle
                                    .size16weight400blue,
                              ),
                            ),
                            const SizedBox(
                                width:
                                3),
                            Text(
                              "لديك حساب؟",
                              style: TxtStyle
                                  .size16weight400grey,
                            ),
                          ],
                        ),

                        const SizedBox(
                            height:
                            30),
                      ],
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