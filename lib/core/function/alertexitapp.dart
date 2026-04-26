import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

Future<bool> alertExitApp() async {
  bool shouldExit = false;

  await Get.defaultDialog(
    title: "تنبيه",
    titleStyle: const TextStyle(color: Colors.red),
    middleText: "هل تريد الخروج من التطبيق؟",
    barrierDismissible: false,
    actions: [
      ElevatedButton(
        onPressed: () {
          shouldExit = true; // المستخدم وافق
          Get.back();
        },
        child: const Text("تأكيد"),
      ),
      ElevatedButton(
        onPressed: () {
          shouldExit = false; // المستخدم رفض
          Get.back();
        },
        child: const Text("إلغاء"),
      ),
    ],
  );

  if (shouldExit) {
    SystemNavigator.pop(); // يخرج من التطبيق
  }

  return false; // لمنع الخروج التلقائي
}





// import 'dart:io';
// import 'package:ecommercecourse/core/constant/color.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// Future<bool> alertExitApp() {
//   Get.defaultDialog(
//       title: "تنبيه",
//       titleStyle:const  TextStyle(color: AppColor.primaryColor , fontWeight: FontWeight.bold),
//       middleText: "هل تريد الخروج من التطبيق",
//       actions: [
//         ElevatedButton(
//             style: ButtonStyle(
//                 backgroundColor:
//                     MaterialStateProperty.all(AppColor.primaryColor)),
//             onPressed: () {
//               exit(0);
//             },
//             child:const Text("تاكيد")),
//         ElevatedButton(
//             style: ButtonStyle(
//                 backgroundColor:
//                     MaterialStateProperty.all(AppColor.primaryColor)),
//             onPressed: () {
//               Get.back();
//             },
//             child:const Text("الغاء"))
//       ]);
//   return Future.value(true);
// }