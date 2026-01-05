import 'package:get/get.dart';
import '../../../core/global_widgets/app_snackbar.dart';
import '../ui/2.signup_ui.dart';

class RoleController extends GetxController {
  // 0 -> none, 1 -> founder/help, 2 -> seeker/need help
  final RxInt selectedIndex = 0.obs;
  final RxBool isLoading = false.obs;

  void select(int index) {
    selectedIndex.value = index;
  }

  Future<void> onContinue() async {
    if (selectedIndex.value == 0) {
      AppSnackbar.show(message: 'Please select a role', isSuccess: false);
      return;
    }

    try {
      isLoading.value = true;
      final role = selectedIndex.value == 1 ? 'FOUNDER' : 'SEEDER';
      await Future.delayed(const Duration(milliseconds: 400));
      Get.to(() => SignUpUI(
        
      ), arguments: {'role': role});
    } catch (e) {
      AppSnackbar.show(message: 'Failed to continue', isSuccess: false);
    } finally {
      isLoading.value = false;
    }
  }
}
