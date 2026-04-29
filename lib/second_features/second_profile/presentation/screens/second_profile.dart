import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/dio_helper.dart';
import '../../../../core/utils/color_manager.dart';
import '../../../../core/utils/txt_manager.dart';
import '../../../../features/auth/log_in/presentation/screen/log_in_screen.dart';
import '../../../../features/orders/presesntation/screen/my_order.dart';

import '../../logic/profile_cubit.dart';
import '../../logic/profile_state.dart';

class SecondProfile extends StatelessWidget {
  const SecondProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..getProfile(),
      child: Scaffold(
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProfileError) {
              return Center(child: Text(state.error));
            }

            if (state is ProfileSuccess) {
              final data = state.model.data;

              return SingleChildScrollView(
                child: Column(
                  children: [
                    /// 🔵 HEADER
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
                        padding:
                        const EdgeInsets.only(top: 55, left: 20, right: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => MyOrder()),
                                );
                              },
                              child: const Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              "الملف الشخصي للمورد",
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
                          /// 🧾 STORE DATA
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
                                Text(
                                  data.businessName,
                                  style: const TextStyle(
                                    color: Color.fromRGBO(26, 32, 44, 1),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                buildStoreItem(
                                  icon: Icons.email_outlined,
                                  text: data.email,
                                ),

                                buildStoreItem(
                                  icon: Icons.phone_outlined,
                                  text: data.phoneNumber,
                                ),

                                buildStoreItem(
                                  icon: Icons.location_on_outlined,
                                  text: data.city,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// ⚙️ SETTINGS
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

                          /// 🔴 LOGOUT
                          logoutItem(context),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  /// ===================== WIDGETS =====================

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
              const Icon(Icons.arrow_back_ios_new,
                  size: 16, color: Colors.grey),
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

  /// 🔥 LOGOUT AFTER FIX
  Widget logoutItem(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // 🧹 امسح التوكن من الكاش
        await CacheHelper.removeData(key: 'token');

        // 🧹 امسحه من Dio
        DioHelper.removeToken();

        // 🚀 روح للـ login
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
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFFFE5E5),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.logout, color: Colors.red),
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
}