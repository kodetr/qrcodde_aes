import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrcodde_aes/app/data/db/db_manager.dart';
import 'package:qrcodde_aes/app/data/models/aes_model.dart';
import 'package:sqflite/sqflite.dart';

class HomeController extends GetxController {
  RxList allAes = <AesModel>[].obs;
  DatabaseManager database = DatabaseManager.instance;
  TextEditingController privateC = TextEditingController();

  Future<void> getAllAES() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("aes");

    if (data.isNotEmpty) {
      allAes(AesModel.toJsonList(data));
      allAes.refresh();
    } else {
      allAes.clear();
      allAes.refresh();
    }
  }

  Future deleteAES(int id) async {
    Database db = await database.db;
    await db.delete(
      "aes",
      where: 'id = ?',
      whereArgs: [id],
    );
    await getAllAES();
  }

  // Future getUrlAES(String url) async {
  //   Database db = await database.db;
  //   return Sqflite.firstIntValue(
  //     await db.rawQuery('SELECT * FROM aes WHERE url = $url'));
  // }

  Future<List<Map<String, dynamic>>> getUrlAES(String url) async {
    Database db = await database.db;
    List<Map<String, dynamic>> result = await db.rawQuery(
      "SELECT * FROM aes WHERE encrypt = ?",
      [url],
    );
    // Menutup koneksi database
    // await db.close();
    // Mengembalikan hasil query
    return result;
  }

  @override
  void onInit() {
    getAllAES();
    super.onInit();
  }
}
