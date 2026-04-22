import 'package:flutter/material.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../core/widgets/second_app_text_field.dart';

class ProductInfoSection
    extends StatefulWidget {
  final TextEditingController
  nameController;

  final TextEditingController
  descController;

  final String selectedCategory;

  final Function(String)
  onCategorySelected;

  const ProductInfoSection({
    super.key,
    required this.nameController,
    required this.descController,
    required this.selectedCategory,
    required this
        .onCategorySelected,
  });

  @override
  State<ProductInfoSection>
  createState() =>
      _ProductInfoSectionState();
}

class _ProductInfoSectionState
    extends State<
        ProductInfoSection> {
  final List<String> categories =
  [
    "أقمشة",
    "ملابس جاهزة",
    "ملابس رجالية",
    "ملابس تقليدية",
    "اكسسوارات",
  ];

  @override
  Widget build(
      BuildContext context) {
    return Container(
      margin:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius:
        BorderRadius.circular(
            16),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.end,
        children: [
          Text(
            "معلومات المنتج",
            style: TxtStyle
                .size20weight700Black,
          ),

          const SizedBox(
              height: 16),

          Text(
            "اسم المنتج",
            style: TxtStyle
                .size16weight400black,
          ),

          const SizedBox(
              height: 8),

          secondAppTextField(
            hintTxt:
            'مثال: قماش قطن مصري',
            textEditingController:
            widget
                .nameController,
          ),

          const SizedBox(
              height: 16),

          Text(
            "نوع النشاط",
            style: TxtStyle
                .size16weight400black,
          ),

          const SizedBox(
              height: 10),

          Directionality(
            textDirection:
            TextDirection.rtl,
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
              categories.map(
                    (item) {
                  return CustomChip(
                    text: item,
                    isSelected:
                    widget
                        .selectedCategory ==
                        item,
                    onTap: () {
                      widget.onCategorySelected(
                          item);
                      setState(
                              () {});
                    },
                  );
                },
              ).toList(),
            ),
          ),

          const SizedBox(
              height: 16),

          Text(
            "وصف المنتج",
            style: TxtStyle
                .size16weight400black,
          ),

          const SizedBox(
              height: 8),

          secondAppTextField(
            hintTxt:
            'أدخل الوصف',
            textEditingController:
            widget
                .descController,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class CustomChip
    extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomChip({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(
      BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration:
        BoxDecoration(
          borderRadius:
          BorderRadius.circular(
              12),
          color: Colors.white,
          border: Border.all(
            color: isSelected
                ? ColorsManager
                .textFieldBorder
                : Colors.grey
                .shade300,
            width:
            isSelected
                ? 2
                : 1,
          ),
        ),
        child: Text(
          text,
          style: TxtStyle
              .size16weight400black,
        ),
      ),
    );
  }
}