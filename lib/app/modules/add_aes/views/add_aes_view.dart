import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrcodde_aes/app/modules/add_aes/controllers/add_aes_controller.dart';
import 'package:qrcodde_aes/app/modules/home/controllers/home_controller.dart';
import 'package:qrcodde_aes/app/shared/theme.dart';
import 'package:qrcodde_aes/app/widgets/button.dart';
import 'package:qrcodde_aes/app/widgets/random_hex.dart';
import 'package:qrcodde_aes/app/widgets/snackbar_page.dart';

class AddAesView extends GetView<AddAesController> {
  final HomeController homeC = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'ADD AES128',
          style: TextStyle(color: whiteColor),
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.keyC.text = randomHexString(16);
              controller.ivectorC.text = randomHexString(16);
            },
            child: Text(
              'Generate',
              style: whiteTextStyle.copyWith(color: whiteColor, fontSize: 15),
            ),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: controller.titleC,
            decoration: const InputDecoration(
              labelText: "Title",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller.urlC,
            decoration: const InputDecoration(
              labelText: "Plain Text / Url",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller.keyC,
            maxLength: 16,
            // enabled: false,
            // obscureText: true,
            decoration: const InputDecoration(
              labelText: "Private Key",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Obx(
            () => CustomFilledButton(
              onPressed: () async {
                if (controller.keyC.text.length == 16) {
                  if (controller.isLoading.isFalse) {
                    controller.addAES(context);
                    await homeC.getAllAES();
                    Get.back();
                  }
                } else {
                  SnackBarPage.showToast(
                      context, 'Private key input 16 required');
                }
              },
              title:
                  controller.isLoading.isFalse ? "SAVE AES128" : "LOADING...",
            ),
          ),
        ],
      ),
    );
  }
}
