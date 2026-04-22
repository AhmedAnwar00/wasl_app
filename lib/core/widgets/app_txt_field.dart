import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';

import '../utils/txt_manager.dart';

class AppTxtField extends StatefulWidget {
  String hintTxt;
  TextEditingController textEditingController;
  int? maxLines;

   AppTxtField({super.key, required this.hintTxt, required this.textEditingController,this.maxLines,
  });

  @override
  State<AppTxtField> createState() => _AppTxtFieldState();
}

class _AppTxtFieldState extends State<AppTxtField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.textEditingController,
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      maxLines: widget.maxLines ?? 1,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        hintText: widget.hintTxt,
        hintStyle: TxtStyle.size14weight400grey,
        filled: true,
        fillColor: ColorsManager.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none
        ),
          focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: ColorsManager.textFieldBorder,
        width: 1,
      ),
    ),


      ),

    );
  }
}
