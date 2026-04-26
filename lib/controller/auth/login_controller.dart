import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:flutter_application_1/data/datasource/remote/auth/login.dart';

import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  MyServices myServices = Get.find();
  LoginData loginData = LoginData(Get.find());
  StatusRequest statusRequest = StatusRequest.none;

  bool isshowpassword = true;
  showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }

  @override
  login() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await loginData.logindata(email.text, password.text);
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          if (response['data']['users_approve'] == "1") {
            myServices.sharedPreferences.setString(
              "id",
              response['data']['users_id'],
            );
            myServices.sharedPreferences.setString(
              "username",
              response['data']['users_name'],
            );
            myServices.sharedPreferences.setString(
              "email",
              response['data']['users_email'],
            );
            myServices.sharedPreferences.setString(
              "phone",
              response['data']['users_phone'],
            );
            myServices.sharedPreferences.setString("step", "2");

            Get.offNamed(AppRoute.homescreen);
          } else {
            Get.toNamed(
              AppRoute.verfiyCodeSignUp,
              arguments: {"email": email.text},
            );
          }
        }

        // FirebaseMessaging.instance.subscribeToTopic("users");
        // FirebaseMessaging.instance.subscribeToTopic("users${userid}");
      } else {
        Get.defaultDialog(
          title: "ُWarning",
          middleText: "Email Or Password Not Correct",
        );
        statusRequest = StatusRequest.failure;
      }

      update();
    }
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRoute.signup);
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoute.forgetPassword);
  }

  //        void _initFirebaseMessaging() async {
  //   String? token = await FirebaseMessaging.instance.getToken();
  //   print("----------------------$token");
  // }
  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    //  _initFirebaseMessaging();

    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();

    super.dispose();
  }
}
