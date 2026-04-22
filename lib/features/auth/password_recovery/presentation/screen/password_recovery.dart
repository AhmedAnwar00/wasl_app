import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/txt_manager.dart';
import 'package:wasl_app/core/widgets/app_button.dart';

import '../../../../../core/widgets/app_txt_field.dart';
import '../../../link_send/presentation/screen/link_send.dart';

class PasswordRecovery extends StatelessWidget {
   PasswordRecovery({super.key});
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50,horizontal: 23),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              InkWell(onTap: (){
                Navigator.pop(context);
              },
                child: Icon(
                  Icons.arrow_forward_ios_outlined,
                  color: Colors.black,
                  size: 24,
                ),
              ),
          
              SizedBox(height: 10),
          
              Text(
                "استعادة كلمة المرور",
                style: TxtStyle.size26weight400blue,
              ),
              SizedBox(
                height: 8,
              ),
              Text("أدخل بريدك الإلكتروني لإرسال رابط إعادة تعيين كلمة المرور",
              style: TxtStyle.size14weight400grey,
                textAlign: TextAlign.right,
              ),
              SizedBox(height:44),
              Text("البريد الإلكتروني",
              style: TxtStyle.size16weight400black,
              ),
              SizedBox(
                height: 8,
              ),
              AppTxtField(hintTxt:"أدخل البريد الإلكتروني",textEditingController: TextEditingController()),
              SizedBox(
                height: 24,
              ),
              InkWell(onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>LinkSend()));
              },
          
                  child: AppButton(buttonText: "إرسال الرابط")),
              SizedBox(
                height: 460,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:  90.0,vertical: 11),
                child: InkWell(onTap: (){
                  Navigator.pop(context);
                },
                  child: Text("العودة إلى تسجيل الدخول",
                  style: TxtStyle.size16weight700Blue,
          
                  ),
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}