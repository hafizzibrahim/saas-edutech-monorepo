import 'package:get/get.dart';
import '../modules/auth/web_login/bindings/web_login_binding.dart';
import '../modules/auth/web_login/views/web_login_view.dart';
import '../modules/dashboard/home/bindings/dashboard_binding.dart';
import '../modules/dashboard/home/views/dashboard_view.dart';
// import '../modules/auth/pin_login/bindings/pin_login_binding.dart';
// import '../modules/auth/pin_login/views/pin_login_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL_WEB = Routes.WEB_LOGIN;
  static const INITIAL_KIOSK = Routes.KIOSK_LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.WEB_LOGIN,
      page: () => const WebLoginView(),
      binding: WebLoginBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    // GetPage(
    //   name: _Paths.KIOSK_LOGIN,
    //   page: () => const PinLoginView(),
    //   binding: PinLoginBinding(),
    // ),
  ];
}
