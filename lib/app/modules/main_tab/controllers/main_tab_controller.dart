import 'package:get/get.dart';

class MainTabController extends GetxController {
  var currentIndex = 3.obs;
  var isAuthInitialized = false;

  @override
  void onInit() {
    super.onInit();
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
