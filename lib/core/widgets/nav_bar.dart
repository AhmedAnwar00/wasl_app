import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:wasl_app/features/home/presentation/screen/home_page.dart';

import '../../features/payment/presentation/screens/payment_start.dart';
import '../../features/profile/presentation/screen/profile_screen.dart';
import '../../features/suppliers/presentation/screen/suppliers_screen.dart';

class NavBar extends StatefulWidget {
  final int initialIndex;

  const NavBar({super.key, this.initialIndex = 3});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {

  late int _selectedIndex;

  /// 👇 لكل تاب Navigator خاص بيه
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  /// 🔥 كل Tab ليه Navigator
  Widget _buildTabNavigator(int index, Widget child) {
    return Navigator(
      key: _navigatorKeys[index],
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => child,
        );
      },
    );
  }

  /// 👇 الصفحات
  List<Widget> get _pages => [
    _buildTabNavigator(0, const ProfileScreen()),
    _buildTabNavigator(1, const payment_start()),
    _buildTabNavigator(2, const SuppliersScreen()),
    _buildTabNavigator(3, const HomePage()),
  ];

  /// 👇 لو عايز تخفي الـ NavBar في صفحات معينة
  bool _showNavBar(BuildContext context) {
    final route = ModalRoute.of(context);
    return route?.settings.name != "hideNav";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔥 IndexedStack يحافظ على الصفحات
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      /// 🔽 Bottom Nav
      bottomNavigationBar: _showNavBar(context)
          ? Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              gap: 4,
              activeColor: const Color.fromRGBO(0, 101, 245, 1),
              iconSize: 20,
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 13),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: Colors.grey[100]!,
              color: Colors.black,

              tabs: [

                /// حسابي
                GButton(
                  icon: Icons.circle,
                  iconColor: Colors.transparent,
                  leading: Image.asset(
                    "assets/icons/profile.png",
                    color: _selectedIndex == 0
                        ? const Color.fromRGBO(0, 101, 245, 1)
                        : const Color.fromRGBO(83, 86, 89, 1),
                    width: 20,
                  ),
                  text: 'حسابي',
                ),

                /// الطلبات
                GButton(
                  icon: Icons.circle,
                  iconColor: Colors.transparent,
                  leading: Image.asset(
                    "assets/icons/orders.png",
                    color: _selectedIndex == 1
                        ? const Color.fromRGBO(0, 101, 245, 1)
                        : const Color.fromRGBO(83, 86, 89, 1),
                    width: 20,
                  ),
                  text: 'الطلبات',
                ),

                /// الموردين
                GButton(
                  icon: Icons.circle,
                  iconColor: Colors.transparent,
                  leading: Image.asset(
                    "assets/icons/suppliers.png",
                    color: _selectedIndex == 2
                        ? const Color.fromRGBO(0, 101, 245, 1)
                        : const Color.fromRGBO(83, 86, 89, 1),
                    width: 20,
                  ),
                  text: 'الموردين',
                ),

                /// الرئيسية
                GButton(
                  icon: Icons.circle,
                  iconColor: Colors.transparent,
                  leading: Image.asset(
                    "assets/icons/home.png",
                    color: _selectedIndex == 3
                        ? const Color.fromRGBO(0, 101, 245, 1)
                        : const Color.fromRGBO(83, 86, 89, 1),
                    width: 20,
                  ),
                  text: 'الرئيسية',
                ),
              ],

              selectedIndex: _selectedIndex,

              onTabChange: (index) {
                if (index == _selectedIndex) {
                  /// لو ضغط على نفس التاب يرجع لأول صفحة
                  _navigatorKeys[index]
                      .currentState
                      ?.popUntil((route) => route.isFirst);
                } else {
                  setState(() {
                    _selectedIndex = index;
                  });
                }
              },
            ),
          ),
        ),
      )
          : null,
    );
  }
}