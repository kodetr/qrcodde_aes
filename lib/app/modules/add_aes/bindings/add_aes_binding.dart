import 'package:get/get.dart';
import 'package:qrcodde_aes/app/modules/add_aes/controllers/add_aes_controller.dart';

class AddAesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddAesController>(
      () => AddAesController(),
    );
  }
}
