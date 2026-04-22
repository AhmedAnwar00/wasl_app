import 'package:flutter/material.dart';
import 'package:wasl_app/core/utils/color_manager.dart';

import '../../../../core/utils/txt_manager.dart';
import '../../../../second_features/second_auth/login/presentation/screen/second_login_screen.dart';
import '../../../auth/log_in/presentation/screen/log_in_screen.dart';
import '../../../auth/register/presentation/screen/register_screen.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(height: 20),

              /// العنوان
              Text(
                "اختر نوع الحساب",
                style: TxtStyle.size22weight700blue,
              ),

              const SizedBox(height: 6),

              /// الوصف
              Text(
                "حدد نوع حسابك للمتابعة",
                style: TxtStyle.size16weight400grey,
              ),

              const SizedBox(height: 32),

              /// تاجر
              _buildOption(
                index: 0,
                title: "تاجر",
                subtitle: "لشراء المنتجات من الموردين وإدارة طلباتك",
              ),

              const SizedBox(height: 16),

              /// مورد
              _buildOption(
                index: 1,
                title: "مورد",
                subtitle: "لعرض منتجاتك واستقبال الطلبات من التجار",
              ),

              const SizedBox(height: 24),

              /// زر المتابعة
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selectedIndex != null
                      ? () {
                    if (selectedIndex == 0) {
                      /// لو اختار تاجر
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  LogInScreen(),
                        ),
                      );
                    } else if (selectedIndex == 1) {
                      /// لو اختار مورد
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SecondLoginScreen(),
                        ),
                      );
                    }
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.textFieldBorder,
                    disabledBackgroundColor: ColorsManager.blueSky,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "متابعة",
                    style: TxtStyle.size16weight700white,
                  ),
                ),
              ),

              const Spacer(),

              /// إنشاء حساب

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption({
    required int index,
    required String title,
    required String subtitle,
  }) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
            isSelected ? ColorsManager.blue : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            /// الراديو
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? ColorsManager.blue
                      : Colors.grey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: ColorsManager.blue,
                    shape: BoxShape.circle,
                  ),
                ),
              )
                  : null,
            ),

            const SizedBox(width: 12),

            /// النصوص
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: TxtStyle.size20weight700Blue,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    textAlign: TextAlign.right,
                    style: TxtStyle.size18weight400grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}