import 'package:get/get.dart';
import 'package:qrcodde_aes/app/modules/edit_aes/controllers/edit_aes_controller.dart';

class EditAesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditAesController>(
      () => EditAesController(),
    );
  }
}
