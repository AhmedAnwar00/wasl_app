import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';

import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_txt_field.dart';
import '../../../../../core/widgets/nav_bar.dart';
import '../../../../../core/widgets/password_txt_field.dart';
import '../../../log_in/presentation/screen/log_in_screen.dart';
import '../../logic/cubit.dart';
import '../../logic/states.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => NavBar()),
            );
          }

          if (state is RegisterErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          var cubit = RegisterCubit.get(context);

          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.only(
                left: 18,
                right: 18,
                top: 35,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.arrow_forward_ios_outlined,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "إنشاء حساب تاجر",
                      style:
                      TxtStyle.size29weight400blue,
                    ),

                    Text(
                      "أدخل بياناتك لانشاء حساب",
                      style:
                      TxtStyle.size16weight400grey,
                    ),

                    const SizedBox(height: 26),

                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.end,
                      children: [
                        Text(
                          "اسم المتجر أو التاجر",
                          style: TxtStyle
                              .size16weight400black,
                        ),
                        const SizedBox(height: 5),

                        AppTxtField(
                          hintTxt: "أدخل الاسم",
                          textEditingController:
                          cubit
                              .businessNameController,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "رقم الهاتف",
                          style: TxtStyle
                              .size16weight400black,
                        ),
                        const SizedBox(height: 5),

                        AppTxtField(
                          hintTxt:
                          "أدخل رقم هاتفك",
                          textEditingController:
                          cubit.phoneController,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "البريد الإلكتروني",
                          style: TxtStyle
                              .size16weight400black,
                        ),
                        const SizedBox(height: 5),

                        AppTxtField(
                          hintTxt:
                          "أدخل البريد الالكتروني",
                          textEditingController:
                          cubit.emailController,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "كلمة المرور",
                          style: TxtStyle
                              .size16weight400black,
                        ),
                        const SizedBox(height: 5),

                        PasswordTxtField(
                          hintTxt:
                          "أدخل كلمة المرور",
                          textEditingController:
                          cubit
                              .passwordController,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "تأكيد كلمة المرور",
                          style: TxtStyle
                              .size16weight400black,
                        ),
                        const SizedBox(height: 5),

                        PasswordTxtField(
                          hintTxt:
                          "أعد ادخال كلمة المرور",
                          textEditingController:
                          cubit
                              .confirmPasswordController,
                        ),

                        const SizedBox(height: 20),

                        state
                        is RegisterLoadingState
                            ? const Center(
                          child:
                          CircularProgressIndicator(),
                        )
                            : InkWell(
                          onTap: () {
                            cubit.userRegister();
                          },
                          child: AppButton(
                            buttonText:
                            "إنشاء الحساب",
                          ),
                        ),

                        const SizedBox(height: 180),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                        LogInScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                "تسجيل الدخول",
                                style: TxtStyle
                                    .size16weight400blue,
                              ),
                            ),
                            const SizedBox(
                                width: 3),
                            Text(
                              "لديك حساب؟",
                              style: TxtStyle
                                  .size16weight400grey,
                            ),
                          ],
                        ),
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