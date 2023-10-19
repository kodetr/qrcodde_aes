import 'dart:math';
import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qrcodde_aes/app/shared/theme.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

class ViewAES128 extends StatefulWidget {
  final String myQR;
  const ViewAES128(this.myQR);

  @override
  _GeneratedQRState createState() => _GeneratedQRState();
}

class _GeneratedQRState extends State<ViewAES128> {
  ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          "VIEW QRCODE",
          style: TextStyle(color: whiteColor),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.share,
              color: Colors.white,
            ),
            onPressed: () {
              _shareQrCode();
            },
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Screenshot(
            controller: screenshotController,
            child: Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Container(
                  color: Colors.white,
                  child: PrettyQr(
                    // image: const AssetImage('assets/icon_lock.png'),
                    size: 200,
                    // elementColor:
                    //     Color((Random().nextDouble() * 0xFFFFFF).toInt())
                    //         .withOpacity(1.0),
                    data: widget.myQR,
                    errorCorrectLevel: QrErrorCorrectLevel.M,
                    typeNumber: null,
                    roundEdges: true,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            'Encrypt :',
            style: blackTextStyle.copyWith(
              fontSize: 20,
              fontWeight: bold,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Center(
              child: Text(
                '${widget.myQR}',
                style: blackTextStyle.copyWith(
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _shareQrCode() async {
    final directory = (await getApplicationDocumentsDirectory()).path;
    screenshotController.capture().then((Uint8List? image) async {
      if (image != null) {
        try {
          String fileName = DateTime.now().microsecondsSinceEpoch.toString();
          final imagePath = await File('$directory/$fileName.jpg').create();
          if (imagePath != null) {
            await imagePath.writeAsBytes(image);
            Share.shareFiles([imagePath.path]);
          }
        } catch (error) {}
      }
    }).catchError((onError) {
      print('Error --->> $onError');
    });
  }
}
