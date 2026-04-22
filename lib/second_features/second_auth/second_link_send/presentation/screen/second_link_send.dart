import 'package:flutter/material.dart';

import '../../../../../core/utils/txt_manager.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../features/auth/log_in/presentation/screen/log_in_screen.dart';
import '../../../../../features/auth/password_recovery/presentation/screen/password_recovery.dart';

class SecondLinkSend extends StatelessWidget {
  const SecondLinkSend({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13),
        child: Column(

          children: [
            Spacer(),
            Image.asset("assets/images/email_link.png"),
            SizedBox(height: 16,),
            Text("تم إرسال الرابط",
              style: TxtStyle.size26weight400blue,
            ),
            Text("تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني",
              style: TxtStyle.size14weight400grey,
            ),
            SizedBox(
              height: 8,
            ),
            Text("mocc23@gmail.com",
              style: TxtStyle.size14weight400Black,
            ),
            SizedBox(
              height: 29,
            ),
            InkWell(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> LogInScreen ()));
            },

                child: AppButton(buttonText: "العودة الي تسجيل الدخول")),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PasswordRecovery()));
                },
                  child: Text(" إعادة الإرسال",
                    style: TxtStyle.size16weight400blue,
                  ),
                ),
                SizedBox(width: 5,),
                Text("لم يصلك البريد؟ ",
                  style: TxtStyle.size16weight400grey,
                ),
                SizedBox(
                  height: 150,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
