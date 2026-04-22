import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import '../utils/txt_manager.dart';

class secondAppTextField extends StatefulWidget {
  final String hintTxt;
  final TextEditingController textEditingController;
  final int? maxLines;
  const secondAppTextField({
    super.key,
    required this.hintTxt,
    required this.textEditingController,
    this.maxLines,
  });
  @override
  State<secondAppTextField> createState() => _AppTxtFieldState();
}
class _AppTxtFieldState extends State<secondAppTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.textEditingController,
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      maxLines: widget.maxLines ?? 1,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),

        hintText: widget.hintTxt,
        hintStyle: TxtStyle.size14weight400grey,

        /// لون الخلفية (أفتح شوية عشان يبان)
        filled: true,
        fillColor: Colors.white,

        /// الشكل العادي
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),

        /// لما تضغط عليه
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: ColorsManager.textFieldBorder,
            width: 1.5,
          ),
        ),

        /// error (احترافي)
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}