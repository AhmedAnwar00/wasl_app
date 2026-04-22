import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wasl_app/core/widgets/app_button.dart';

import '../../../../../core/utils/txt_manager.dart';
import '../../../../../core/widgets/app_txt_field.dart';
import '../../../../../core/widgets/nav_bar.dart';
import '../../../../../core/widgets/password_txt_field.dart';
import '../../../password_recovery/presentation/screen/password_recovery.dart';
import '../../../register/presentation/screen/register_screen.dart';
import '../../logic/cubit.dart';
import '../../logic/states.dart';

class LogInScreen extends StatelessWidget {
  LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => NavBar(),
              ),
            );
          }

          if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          var cubit = LoginCubit.get(context);

          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        vertical: 50,
                        horizontal: 105,
                      ),
                      child: Column(
                        children: [
                          Text(
                            "مرحبا بك في",
                            style: TxtStyle
                                .size29weight400blue,
                          ),
                          const SizedBox(
                              height: 12),
                          Image.asset(
                            "assets/logos/link_text.png",
                            width: 148.02,
                            height: 25.28,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    Text(
                      "تسجيل الدخول كتاجر",
                      style: TxtStyle
                          .size23weight700black,
                    ),

                    Text(
                      "ادخل الايميل وكلمة المرور للدخول الي حسابك",
                      style: TxtStyle
                          .size16weight400grey,
                    ),

                    const SizedBox(height: 30),

                    Text(
                      "البريد الإلكتروني",
                      style: TxtStyle
                          .size16weight400black,
                    ),

                    const SizedBox(height: 10),

                    AppTxtField(
                      hintTxt:
                      "أدخل البريد الإلكتروني",
                      textEditingController:
                      cubit.emailController,
                    ),

                    const SizedBox(height: 13),

                    Text(
                      "كلمة المرور",
                      style: TxtStyle
                          .size16weight400black,
                    ),

                    const SizedBox(height: 8),

                    PasswordTxtField(
                      hintTxt:
                      "أدخل كلمة المرور",
                      textEditingController:
                      cubit.passwordController,
                    ),

                    const SizedBox(height: 12),

                    Align(
                      alignment:
                      Alignment.centerLeft,
                      child: InkWell(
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

                    const SizedBox(height: 23),

                    state
                    is LoginLoadingState
                        ? const Center(
                      child:
                      CircularProgressIndicator(),
                    )
                        : InkWell(
                      onTap: () {
                        cubit.userLogin();
                      },
                      child: AppButton(
                        buttonText:
                        "تسجيل الدخول",
                      ),
                    ),

                    const SizedBox(height: 250),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                    RegisterScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "إنشاء حساب جديد",
                            style: TxtStyle
                                .size16weight400blue,
                          ),
                        ),
                        const SizedBox(
                            width: 3),
                        Text(
                          "ليس لديك حساب؟",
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