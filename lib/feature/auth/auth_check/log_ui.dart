// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/const/image_path.dart';
// import '../../../core/global_widgets/custom_input_field.dart';
// import '../../../core/global_widgets/app_button.dart';
// import '../controller/log_controller.dart';

// class LogUI extends StatelessWidget {
//   final LogController controller = Get.put(LogController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               const SizedBox(height: 40),
//               Image.asset(ImagesPath.login, height: 120),
//               const SizedBox(height: 20),
//               const Text(
//                 'Login First',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 30),
//               CustomInputField(
//                 controller: controller.emailController,
//                 hintText: 'Email',
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               const SizedBox(height: 16),
//               CustomInputField(
//                 controller: controller.passwordController,
//                 hintText: 'Password',
//                 obscureText: true,
//               ),
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: TextButton(
//                   onPressed: () {},
//                   child: const Text('Forget Password?'),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Obx(
//                 () => controller.isLoading.value
//                     ? const CircularProgressIndicator()
//                     : AppButton(label: 'Log In', onTap: controller.login),
//               ),
//               const Spacer(),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text("Don't have an account? "),
//                   GestureDetector(
//                     onTap: () {
//                       // Navigate to Sign Up
//                     },
//                     child: const Text(
//                       'Sign up',
//                       style: TextStyle(color: Colors.blue),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
