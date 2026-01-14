import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/feature/Widget/animation.dart';
import 'package:api_test/feature/Widget/layout_widget/align.dart';
import 'package:api_test/feature/Widget/appbar.dart';
import 'package:api_test/feature/Widget/layout_widget/container.dart';
import 'package:api_test/feature/Widget/layout_widget/aspectratio.dart';
import 'package:api_test/feature/Widget/layout_widget/widget.dart';
import 'package:api_test/feature/Widget/safearea.dart';
import 'package:api_test/feature/Widget/stack.dart';
import 'package:api_test/feature/auth/controller/ai_generate_controller.dart';
import 'package:api_test/feature/auth/controller/home_controller.dart';
import 'package:api_test/feature/auth/ui/0.splash_ui.dart';
import 'package:api_test/feature/auth/ui/my_challenges_controller.dart';
import 'package:api_test/feature/get_call.dart/notification_page.dart';
import 'package:api_test/feature/map/map_all_feature/marker/marker_view.dart';
import 'package:api_test/feature/map/map_test/map_view.dart';
import 'package:api_test/feature/map/test.dart';
import 'package:api_test/feature/map/test_map.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configEasyLoading();
  await SharedPreferences.getInstance();
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode
        .immersiveSticky, // This hides both status bar and navigation bar
    overlays: [], // No overlays
  );
  runApp(const MyApp());
}

void configEasyLoading() {
  EasyLoading.instance
    ..loadingStyle = EasyLoadingStyle.custom
    ..backgroundColor = AppColors.bgColor
    ..textColor = Colors.white
    ..indicatorColor = Colors.white
    ..maskColor = Colors.green
    ..userInteractions = false
    ..dismissOnTap = false;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 640),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return child ?? SizedBox.shrink();
        },
        home: MarkerView(),
        // initialBinding: BindingsBuilder(() {
        //   Get.put(HomeController());
        //   Get.put(AiGenerateController());
        //   Get.put(MyChallengesController());
        // }),
      ),
    );
  }
}
