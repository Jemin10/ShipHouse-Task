import 'package:get/get.dart';
import 'package:shiphouse_demo/ui/pages/home/home_screen.dart';
import 'package:shiphouse_demo/ui/pages/product_form/product_form_screen.dart';
import 'package:shiphouse_demo/ui/pages/splash/splash_screen.dart';

class AppRoutes {
  static const defaultTransition = Transition.rightToLeft;

  /// PAGES
  static const String splash = '/splash-screen';
  static const String home = '/home-screen';
  static const String productForm = '/product-form-screen';

  static List<GetPage<dynamic>> pages = [
    GetPage<dynamic>(name: splash, page: () => SplashScreen(), transition: defaultTransition),
    GetPage<dynamic>(name: home, page: () => HomeScreen(), transition: defaultTransition),
    GetPage<dynamic>(name: productForm, page: () => ProductFormScreen(), transition: defaultTransition),
  ];
}
