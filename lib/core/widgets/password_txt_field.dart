import 'package:flutter/material.dart';

import '../utils/color_manager.dart';
import '../utils/txt_manager.dart';

class PasswordTxtField extends StatefulWidget {
  String hintTxt;
  TextEditingController textEditingController;

   PasswordTxtField({super.key,required this.hintTxt, required this.textEditingController});

  @override
  State<PasswordTxtField> createState() => _PasswordTxtFieldState();
}

class _PasswordTxtFieldState extends State<PasswordTxtField> {
  bool showPass = false;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: TextFormField(
        obscureText: showPass ? false : true,
        controller: widget.textEditingController,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
            suffixIcon: IconButton(onPressed: (){
              setState(() {
                showPass = !showPass;
              });
            }, icon: Icon(showPass ? Icons.visibility : Icons.visibility_off,
              color: ColorsManager.secondaryGrey,
              size: 16,
            )),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            hintText: widget.hintTxt,
            hintStyle: TxtStyle.size14weight400grey,
            fillColor:ColorsManager.white,
            filled: true,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),

                borderSide: BorderSide.none,
            ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: ColorsManager.textFieldBorder,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}