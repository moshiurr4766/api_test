// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import '../../../core/network_caller/network_caller.dart';
// import '../../../core/global_widgets/app_snackbar.dart';

// class LogController extends GetxController {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final isLoading = false.obs;

//   void login() async {
//     if (emailController.text.isEmpty || passwordController.text.isEmpty) {
//       AppSnackbar.error('Please fill in all fields');
//       return;
//     }

//     isLoading.value = true;

//     final response = await NetworkCaller.postRequest(
//       endpoint: '/login',
//       body: {
//         'email': emailController.text,
//         'password': passwordController.text,
//       },
//     );

//     isLoading.value = false;

//     if (response.isSuccess) {
//       AppSnackbar.success('Login successful');
//       // Navigate to next screen
//     } else {
//       AppSnackbar.error(response.errorMessage ?? 'Login failed');
//     }
//   }

//   @override
//   void onClose() {
//     emailController.dispose();
//     passwordController.dispose();
//     super.onClose();
//   }
// }
