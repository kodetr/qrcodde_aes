import 'package:get/get.dart';
import 'package:qrcodde_aes/app/modules/add_aes/bindings/add_aes_binding.dart';
import 'package:qrcodde_aes/app/modules/add_aes/views/add_aes_view.dart';
import 'package:qrcodde_aes/app/modules/edit_aes/bindings/edit_aes_binding.dart';
import 'package:qrcodde_aes/app/modules/edit_aes/views/edit_aes_view.dart';
import 'package:qrcodde_aes/app/modules/home/bindings/home_binding.dart';
import 'package:qrcodde_aes/app/modules/home/views/home_view.dart';
import 'package:qrcodde_aes/app/modules/splash_page/splash_page.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  // static const INITIAL = Routes.HOME;
  static const INITIAL = Routes.SPLASH_PAGE;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH_PAGE,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.ADD_AES,
      page: () => AddAesView(),
      binding: AddAesBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_AES,
      page: () => EditAesView(),
      binding: EditAesBinding(),
    ),
  ];
}
