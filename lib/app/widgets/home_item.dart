import 'dart:math';

import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qrcodde_aes/app/shared/theme.dart';
import 'package:screenshot/screenshot.dart';

class HomeItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final VoidCallback? onTapImage;
  final VoidCallback? onTapEdit;
  // final VoidCallback? onTapCopy;
  final VoidCallback? onTapDelete;

  const HomeItem({
    Key? key,
    required this.imageUrl,
    required this.title,
    this.onTapImage,
    this.onTapEdit,
    // this.onTapCopy,
    this.onTapDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: whiteColor,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 5,
              ),
              GestureDetector(
                onTap: onTapImage,
                child: PrettyQr(
                  image: const AssetImage('assets/icon_lock.png'),
                  size: 130,
                  elementColor:
                      Color((Random().nextDouble() * 0xFFFFFF).toInt())
                          .withOpacity(1.0),
                  data: imageUrl,
                  errorCorrectLevel: QrErrorCorrectLevel.M,
                  typeNumber: null,
                  roundEdges: true,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                title,
                style: blackTextStyle.copyWith(
                  fontWeight: medium,
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 2,
              ),
              const SizedBox(
                height: 5,
              ),
              const Spacer(),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // GestureDetector(
                    //   onTap: onTapCopy,
                    //   child: const Icon(Icons.copy, size: 20),
                    // ),
                    // const Spacer(),
                    GestureDetector(
                      onTap: onTapEdit,
                      child: const Icon(Icons.edit, size: 20),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: onTapDelete,
                      child: const Icon(Icons.delete, size: 20),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
