import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../dashboard/dashboard_screen.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  final progress = 0.0.obs;

  late final AnimationController logoController;
  late final Animation<double> logoScale;
  late final Animation<double> logoRotate;

  @override
  void onInit() {
    super.onInit();

    logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    logoScale = Tween<double>(begin: 0.6, end: 1.12)
        .chain(CurveTween(curve: Curves.elasticOut))
        .animate(logoController);

    logoRotate = Tween<double>(begin: -0.06, end: 0.06)
        .chain(CurveTween(curve: Curves.easeInOut))
        .animate(logoController);

    logoController.repeat(reverse: true);

    _startFakeLoading();
  }

  void _startFakeLoading() {
    const total = 100;
    int current = 0;

    Timer.periodic(const Duration(milliseconds: 25), (timer) {
      current++;
      progress.value = current / total;
      if (current >= total) {
        timer.cancel();

        Future.delayed(const Duration(milliseconds: 250), () {
          navigateNext();
        });
      }
    });
  }

  void navigateNext() {
    if (kIsWeb) {
      Get.offAll(() => const Dashboard(),
          transition: Transition.fadeIn,
          duration: const Duration(milliseconds: 800));
    } else {
      Get.offAll(() => const Dashboard(),
          transition: Transition.fadeIn,
          duration: const Duration(milliseconds: 600));
    }
  }

  @override
  void onClose() {
    logoController.dispose();
    super.onClose();
  }
}
