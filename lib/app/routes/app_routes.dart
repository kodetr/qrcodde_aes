part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const ADD_AES = _Paths.ADD_AES;
  static const EDIT_AES = _Paths.EDIT_AES;
  static const SPLASH_PAGE = _Paths.SPLASH_PAGE;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const ADD_AES = '/add-aes';
  static const EDIT_AES = '/edit-aes';
  static const SPLASH_PAGE = '/splash-page';
}
