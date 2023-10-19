import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrcodde_aes/app/algorithms/Aes128.dart';
import 'package:qrcodde_aes/app/data/db/db_manager.dart';
import 'package:qrcodde_aes/app/widgets/snackbar_page.dart';
import 'package:sqflite/sqflite.dart';

class AddAesController extends GetxController {
  RxBool isLoading = false.obs;
  DatabaseManager database = DatabaseManager.instance;

  TextEditingController titleC = TextEditingController();
  TextEditingController urlC = TextEditingController();
  TextEditingController keyC = TextEditingController();
  TextEditingController ivectorC = TextEditingController();

  // AESEncryption encryption = AESEncryption();

  void addAES(BuildContext context) async {
    if (titleC.text.isNotEmpty &&
        urlC.text.isNotEmpty &&
        keyC.text.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;
      await db.insert(
        'aes',
        {
          "title": titleC.text,
          "url": urlC.text,
          "key": keyC.text,
          "encrypt": AES128.encrypt(urlC.text, keyC.text),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      isLoading.value = false;
    } else {
      SnackBarPage.showToast(context, 'incomplete input');
    }
  }
}
