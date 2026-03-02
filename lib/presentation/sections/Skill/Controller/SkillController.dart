import 'package:get/get.dart';

class SkillController extends GetxController {
  // controls: heading, subtitle (line), and skills grid
  RxBool showHeading = false.obs;
  RxBool showSubtitle = false.obs;
  RxBool showSkills = false.obs;

  @override
  void onInit() {
    super.onInit();
    startAnimations();
  }

  /// sequence:
  /// 1) heading
  /// 2) subtitle (small delay)
  /// 3) skills (after short delay)
  void startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 150));
    showHeading.value = true;

    await Future.delayed(const Duration(milliseconds: 220));
    showSubtitle.value = true;

    // small pause before revealing skill cards
    await Future.delayed(const Duration(milliseconds: 300));
    showSkills.value = true;
  }
}
