import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/txt_manager.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_txt_field.dart';
import '../../../../../core/widgets/password_txt_field.dart';
import '../../../../../core/widgets/second_nav_bar.dart';
import '../../../../../features/auth/password_recovery/presentation/screen/password_recovery.dart';
import '../../../second_register/presentation/screen/second_register_screen.dart';
import '../../logic/second_login_cubit.dart';
import '../../logic/second_login_states.dart';

class SecondLoginScreen extends StatelessWidget {
  SecondLoginScreen({super.key});

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController
  passwordController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SecondLoginCubit(),
      child: BlocConsumer<
          SecondLoginCubit,
          SecondLoginStates>(
        listener: (context, state) {
          if (state
          is SecondLoginSuccessState) {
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
          is SecondLoginErrorState) {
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
          SecondLoginCubit.get(
              context);

          return Scaffold(
            body: Padding(
              padding:
              const EdgeInsets.only(
                left: 16,
                right: 16,
              ),
              child:
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .end,
                  children: [
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        vertical:
                        50,
                        horizontal:
                        105,
                      ),
                      child: Column(
                        children: [
                          Text(
                            "مرحبا بك في",
                            style: TxtStyle
                                .size29weight400blue,
                          ),
                          const SizedBox(
                              height:
                              12),
                          Image.asset(
                            "assets/logos/link_text.png",
                            width:
                            148.02,
                            height:
                            25.28,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 40),

                    Text(
                      "تسجيل الدخول كمورد",
                      style: TxtStyle
                          .size23weight700black,
                    ),

                    Text(
                      "ادخل الايميل وكلمة المرور للدخول الي حسابك",
                      style: TxtStyle
                          .size16weight400grey,
                    ),

                    const SizedBox(
                        height: 30),

                    Text(
                      "البريد الإلكتروني",
                      style: TxtStyle
                          .size16weight400black,
                    ),

                    const SizedBox(
                        height: 10),

                    AppTxtField(
                      hintTxt:
                      "أدخل البريد الإلكتروني",
                      textEditingController:
                      emailController,
                    ),

                    const SizedBox(
                        height: 13),

                    Text(
                      "كلمة المرور",
                      style: TxtStyle
                          .size16weight400black,
                    ),

                    const SizedBox(
                        height: 8),

                    PasswordTxtField(
                      hintTxt:
                      "أدخل كلمة المرور",
                      textEditingController:
                      passwordController,
                    ),

                    const SizedBox(
                        height: 12),

                    Padding(
                      padding:
                      const EdgeInsets.only(
                        right: 290,
                      ),
                      child:
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                  PasswordRecovery(),
                            ),
                          );
                        },
                        child: Text(
                          "نسيت كلمة المرور",
                          style: TxtStyle
                              .size12weight700blue,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 23),

                    InkWell(
                      onTap: () {
                        cubit.userLogin(
                          email:
                          emailController
                              .text,
                          password:
                          passwordController
                              .text,
                        );
                      },
                      child: state
                      is SecondLoginLoadingState
                          ? const Center(
                        child:
                        CircularProgressIndicator(),
                      )
                          : AppButton(
                        buttonText:
                        "تسجيل الدخول",
                      ),
                    ),

                    const SizedBox(
                        height:
                        250),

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
                                    SecondRegisterScreen(),
                              ),
                            );
                          },
                          child:
                          Text(
                            "إنشاء حساب جديد",
                            style: TxtStyle
                                .size16weight400blue,
                          ),
                        ),
                        const SizedBox(
                            width:
                            3),
                        Text(
                          "ليس لديك حساب؟ ",
                          style: TxtStyle
                              .size16weight400grey,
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