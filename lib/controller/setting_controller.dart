import 'package:flutter/material.dart';

import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  MyServices myServices = Get.find();

  logout() {
    String userid = myServices.sharedPreferences.getString("id")!;
    //FirebaseMessaging.instance.unsubscribeFromTopic("users");
    //FirebaseMessaging.instance.unsubscribeFromTopic("users${userid}");
    myServices.sharedPreferences.clear();
    Get.snackbar(
      'تأكيد',
      'هل أنت متأكد من تسجيل الخروج؟',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: AppColor.primaryColor,
      duration: Duration(seconds: 6),
      margin: EdgeInsets.all(16),
      borderRadius: 12,

      // زر تسجيل الخروج
      mainButton: TextButton(
        onPressed: () {
          Get.closeAllSnackbars();

          // منطق تسجيل الخروج
          // authController.logout();

          Get.snackbar(
            'تم تسجيل الخروج',
            'نراك قريبًا 👋',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );

          Future.delayed(Duration(seconds: 2), () {
            Get.offAllNamed(AppRoute.login);
          });
        },
        child: Text('تسجيل خروج', style: TextStyle(color: Colors.redAccent)),
      ),

      // زر الإلغاء
      icon: TextButton(
        onPressed: () {
          Get.closeAllSnackbars();
        },
        child: Text('إلغاء', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
