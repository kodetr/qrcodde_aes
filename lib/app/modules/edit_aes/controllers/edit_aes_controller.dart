import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:qrcodde_aes/app/algorithms/AES128.dart';
import 'package:qrcodde_aes/app/data/db/db_manager.dart';
import 'package:sqflite/sqflite.dart';

class EditAesController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController titleC = TextEditingController();
  TextEditingController urlC = TextEditingController();
  TextEditingController keyC = TextEditingController();

  DatabaseManager database = DatabaseManager.instance;

  void editAES(int id) async {
    Database db = await database.db;
    await db.update(
      "aes",
      {
        "id": id,
        "title": titleC.text,
        "url": urlC.text,
        "key": keyC.text,
        "encrypt": AES128.encrypt(urlC.text, keyC.text),
      },
      where: "id = ?",
      whereArgs: [id],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
