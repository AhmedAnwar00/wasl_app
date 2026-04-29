import 'package:flutter/material.dart';
import 'package:wasl_app/core/services/cache_helper.dart';
import 'package:wasl_app/core/services/dio_helper.dart';
import 'package:wasl_app/core/utils/color_manager.dart';
import 'package:wasl_app/second_features/home/presentation/screen/home_screen.dart';
import 'package:wasl_app/second_features/products/presentation/screens/my_products.dart';
import 'package:wasl_app/second_features/products/presentation/screens/product_add.dart';
import 'package:wasl_app/second_features/products/presentation/screens/product_update.dart';
import 'package:wasl_app/second_features/products/presentation/screens/success_product_adding.dart';
import 'package:wasl_app/second_features/second_auth/login/presentation/screen/second_login_screen.dart';
import 'package:wasl_app/second_features/second_auth/second_register/presentation/screen/second_register_screen.dart';
import 'package:wasl_app/second_features/second_orders/data/order_details_model.dart';
import 'package:wasl_app/second_features/second_orders/presentation/screens/merchant_data.dart';
import 'package:wasl_app/second_features/second_orders/presentation/screens/payment_pending.dart';
import 'package:wasl_app/second_features/second_orders/presentation/screens/price_show.dart';
import 'package:wasl_app/second_features/second_orders/presentation/screens/second_my_orders.dart';
import 'package:wasl_app/second_features/second_orders/presentation/screens/success_product_submit.dart';
import 'package:wasl_app/second_features/second_profile/presentation/screens/second_profile.dart';
import 'core/widgets/nav_bar.dart';
import 'features/auth/link_send/presentation/screen/link_send.dart';
import 'features/auth/log_in/presentation/screen/log_in_screen.dart';
import 'features/auth/password_recovery/presentation/screen/password_recovery.dart';
import 'features/auth/register/presentation/screen/register_screen.dart';
import 'features/dashboard/presentation/screens/account_type_screen.dart';
import 'features/home/presentation/screen/home_page.dart';
import 'features/orders/presesntation/screen/my_order.dart';
import 'features/payment/presentation/screens/invoice_details.dart';
import 'features/payment/presentation/screens/payment_method.dart';
import 'features/payment/presentation/screens/payment_start.dart';
import 'features/payment/presentation/screens/payment_successful.dart';
import 'features/payment/presentation/screens/shipping_screen.dart';
import 'features/profile/presentation/screen/profile_screen.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'features/suppliers/presentation/screen/new_order_supplier.dart';
import 'features/suppliers/presentation/screen/order_details.dart';
import 'features/suppliers/presentation/screen/order_success.dart';
import 'features/suppliers/presentation/screen/supplier_details.dart';
import 'features/suppliers/presentation/screen/suppliers_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CacheHelper.init();
  DioHelper.init();
  await CacheHelper.clearData();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Link Wear',
      theme: ThemeData(
        scaffoldBackgroundColor: ColorsManager.backGround,
      ),
      home: SplashScreen(),
    );
  }
}