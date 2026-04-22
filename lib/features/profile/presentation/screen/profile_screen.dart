import 'package:flutter/material.dart';

import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../auth/log_in/presentation/screen/log_in_screen.dart';
import '../../../orders/presesntation/screen/my_order.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget buildSettingItem({
    required IconData icon,
    required String text,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            children: [
              const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Colors.grey,
              ),
              const Spacer(),
              Text(
                text,
                style: TxtStyle.size16weight600LessBlack,
              ),
              const SizedBox(width: 10),
              Icon(icon, color: Colors.grey),
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            color: Color(0xFFE0E0E0),
          ),
      ],
    );
  }

  Widget buildStoreItem({
    required IconData icon,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(239, 247, 255, .5),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            text,
            style: TxtStyle.size14weight400Pencil,
          ),
          const SizedBox(width: 10),
          Icon(icon, color: ColorsManager.blue),
        ],
      ),
    );
  }

  /// 🔴 تسجيل الخروج
  Widget logoutItem(BuildContext context) {
    return GestureDetector(
      onTap: () {

        /// 🔥 يروح للـ Login ويمسح كل اللي قبله
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LogInScreen()),
              (route) => false,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [

            /// 🔴 أيقونة
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFFFE5E5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
            ),

            const Spacer(),

            Text(
              "تسجيل الخروج",
              style: TxtStyle.size16weight600LessBlack,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔵 الهيدر
            Container(
              width: double.infinity,
              height: 170,
              decoration: BoxDecoration(
                color: ColorsManager.textFieldBorder,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 55, left: 20, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MyOrder()),
                        );
                      },
                      child: const Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      "الملف الشخصي",
                      style: TxtStyle.size20weight700White,
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  /// 🧾 بيانات المتجر
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          "متجر الأناقة",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        buildStoreItem(
                          icon: Icons.email_outlined,
                          text: "shop2@gmail.com",
                        ),
                        buildStoreItem(
                          icon: Icons.phone_outlined,
                          text: "01077885624",
                        ),
                        buildStoreItem(
                          icon: Icons.location_on_outlined,
                          text: "القاهرة",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// ⚙️ الإعدادات
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Text(
                                "الإعدادات",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.settings),
                            ],
                          ),
                        ),
                        const Divider(),
                        buildSettingItem(
                          icon: Icons.notifications_none,
                          text: "الإشعارات",
                        ),
                        buildSettingItem(
                          icon: Icons.lock_outline,
                          text: "الأمان وكلمة المرور",
                        ),
                        buildSettingItem(
                          icon: Icons.help_outline,
                          text: "المساعدة والدعم",
                          isLast: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 🔴 تسجيل الخروج
                  logoutItem(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}