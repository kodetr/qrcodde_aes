import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrcodde_aes/app/modules/home/views/home_view.dart';
import 'package:qrcodde_aes/app/routes/app_pages.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Get.offNamedUntil(Routes.HOME, (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffebebeb),
      body: Center(
        child: Container(
          width: 155,
          height: 155,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/logo.png'),
            ),
          ),
        ),
      ),
    );
  }
}
