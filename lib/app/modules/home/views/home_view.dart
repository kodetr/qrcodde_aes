import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qrcodde_aes/app/modules/view_aes/view_aes.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qrcodde_aes/app/algorithms/Aes128.dart';
import 'package:qrcodde_aes/app/data/models/aes_model.dart';
import 'package:qrcodde_aes/app/modules/home/controllers/home_controller.dart';
import 'package:qrcodde_aes/app/routes/app_pages.dart';
import 'package:qrcodde_aes/app/shared/theme.dart';
import 'package:qrcodde_aes/app/widgets/home_item.dart';
import 'package:qrcodde_aes/app/widgets/snackbar_page.dart';
import 'package:qrscan/qrscan.dart' as scanner;
import 'package:permission_handler/permission_handler.dart';
import 'package:regexed_validator/regexed_validator.dart';

class HomeView extends GetView<HomeController> {
  late BuildContext context;
  final HomeController homeC = Get.find();
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    _selectedIndex = index;
    if (_selectedIndex == 1) {
      Get.toNamed(Routes.ADD_AES);
    } else {
      Get.reset();
    }
  }

  validasiQrcode(String encrypt) {
    showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('INPUT PRIVATE KEY'),
        content: Container(
          child: TextField(
            decoration: const InputDecoration(
              labelText: "Private Key",
              border: OutlineInputBorder(),
            ),
            controller: controller.privateC,
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'Cancel'),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.privateC.text.length == 16) {
                try {
                  var _decrypt = AES128
                      .decrypt(encrypt, controller.privateC.text)
                      .toString();
                  _launchURL(_decrypt).toString();
                } catch (e) {
                  SnackBarPage.showToast(
                      context, 'Private key you entered is wrong');
                }
              } else {
                SnackBarPage.showToast(
                    context, 'Private key input 16 required');
              }
            },
            child: const Text('Decrypt'),
          ),
        ],
      ),
    );
  }

  _launchURL(String baseUrl) {
    showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('OUTPUT AES128'),
        content: Text(baseUrl),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'Cancel'),
            child: const Text('Cancel'),
          ),
          validator.url(baseUrl)
              ? TextButton(
                  onPressed: () {
                    final Uri url = Uri.parse(baseUrl);
                    launchUrl(url);
                  },
                  child: const Text('Browser'),
                )
              : const Text(''),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return Scaffold(
      appBar: AppBar(
          title: Text(
        'QRCODE AES128',
        style: whiteTextStyle.copyWith(),
      )),
      bottomNavigationBar: BottomAppBar(
        color: whiteColor,
        shape: const CircularNotchedRectangle(),
        clipBehavior: Clip.antiAlias,
        notchMargin: 6,
        elevation: 0,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          backgroundColor: whiteColor,
          selectedItemColor: blackColor,
          // unselectedItemColor: blackColor,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: blueTextStyle.copyWith(
            fontSize: 10,
            fontWeight: medium,
          ),
          unselectedLabelStyle: blackTextStyle.copyWith(
            fontSize: 10,
            fontWeight: medium,
          ),
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/ic_overview.png',
                width: 20,
              ),
              label: 'Overview',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/qradd.png',
                width: 15,
              ),
              label: 'QR Add',
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
      body: FutureBuilder(
          future: controller.getAllAES(),
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return Obx(
              () => (controller.allAes.length == 0)
                  ? Center(
                      child: SizedBox(
                        height: 250,
                        width: 250,
                        child: Image.asset('assets/empty_data.png'),
                      ),
                    )
                  : buildList(),
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Permission.camera.request();
          String? cameraScanResult = await scanner.scan();

          // print('Hasil : ${encryption.decryptMsg(encryption.getCode('$cameraScanResult')).toString()}');

          // List<Map<String, dynamic>> data =
          //     await controller.getUrlAES('$cameraScanResult');

          // if (data.isNotEmpty) {
          // Proses data yang ditemukan
          // for (var row in data) {
          // print("key: ${row['key']}, ivector: ${row['ivector']} , encrypt: ${row['encrypt']}");

          // print(
          //     'Hasil : ${AES128.decrypt(row['encrypt'], row['key']).toString()}');

          validasiQrcode('$cameraScanResult');
          // }
          // } else {
          //   SnackBarPage.showToast(context, 'Data not found');
          // }
        },
        backgroundColor: purpleColor,
        child: Image.asset(
          'assets/qr-scan.png',
          width: 25,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget buildList() {
    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
      child: GridView.builder(
        itemCount: homeC.allAes.length,
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 5,
            mainAxisSpacing: 5,
            childAspectRatio: 1 / 1.3),
        itemBuilder: (context, index) {
          AesModel aes = homeC.allAes[index];
          return HomeItem(
            imageUrl: '${aes.encrypt}',
            title: '${aes.title}',
            // onTapCopy: () {
            //   Clipboard.getData(Clipboard.kTextPlain).then((value) {
            //     if (value != null) {
            //       aes.url = value.text!;
            //     }
            //     SnackBarPage.showToast(context, 'Copied as plan text');
            //   });
            // },
            onTapImage: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => ViewAES128('${aes.encrypt}')));
            },
            onTapEdit: () {
              //Share.share('${aes.url}');
              Get.toNamed(
                Routes.EDIT_AES,
                arguments: aes,
              );
            },
            onTapDelete: () async {
              homeC.deleteAES(aes.id!);
            },
          );
        },
      ),
    );
  }
}
