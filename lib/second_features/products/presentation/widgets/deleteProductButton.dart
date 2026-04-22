import 'package:flutter/material.dart';

class DeleteProductButton extends StatelessWidget {
  final VoidCallback onTap;

  const DeleteProductButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.red,
            width: 1,
          ),
        ),
        child: const Center(
          child: Text(
            "حذف المنتج",
            style: TextStyle(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: "bold"
            ),
          ),
        ),
      ),
    );
  }
}