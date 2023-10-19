import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qrcodde_aes/app/data/models/aes_model.dart';
import 'package:qrcodde_aes/app/modules/edit_aes/controllers/edit_aes_controller.dart';
import 'package:qrcodde_aes/app/modules/home/controllers/home_controller.dart';
import 'package:qrcodde_aes/app/shared/theme.dart';
import 'package:qrcodde_aes/app/widgets/button.dart';
import 'package:qrcodde_aes/app/widgets/random_hex.dart';

class EditAesView extends GetView<EditAesController> {
  AesModel aes = Get.arguments;
  final HomeController homeC = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.titleC.text = aes.title!;
    controller.urlC.text = aes.url!;
    controller.keyC.text = aes.key!;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'EDIT AES128',
          style: TextStyle(color: whiteColor),
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.keyC.text = randomHexString(16);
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
            decoration: const InputDecoration(
              labelText: "Private Key",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrettyQr(
                image: const AssetImage('assets/icon_lock.png'),
                size: 130,
                elementColor: Color((Random().nextDouble() * 0xFFFFFF).toInt())
                    .withOpacity(1.0),
                data: '${aes.encrypt}',
                errorCorrectLevel: QrErrorCorrectLevel.M,
                typeNumber: null,
                roundEdges: true,
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Encrypt :',
                      style: blackTextStyle.copyWith(
                        fontSize: 20,
                        fontWeight: bold,
                      ),
                    ),
                    Text(
                      '${aes.encrypt}',
                      style: blackTextStyle.copyWith(
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Obx(
            () => CustomFilledButton(
              onPressed: () async {
                if (controller.isLoading.isFalse) {
                  controller.editAES(aes.id!);
                  await homeC.getAllAES();
                  Get.back();
                }
              },
              title:
                  controller.isLoading.isFalse ? "EDIT AES128" : "LOADING...",
            ),
          ),
        ],
      ),
    );
  }
}
