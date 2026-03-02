import 'package:get/get.dart';

class RecentWorksController extends GetxController {
  RxBool showHeading = false.obs;
  RxList<bool> visibleCards = <bool>[].obs;

  @override
  void onInit() {
    showHeading.value = true;

    // Max 50 cards support
    visibleCards.value = List.generate(50, (_) => false);
    super.onInit();
  }

  void triggerAnimation(int index) {
    if (!visibleCards[index]) {
      visibleCards[index] = true;
      visibleCards.refresh();
    }
  }
}
