import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/services/myservises.dart';

import 'package:get/get.dart';

class Mymddlere extends GetMiddleware{
  @override
  int? get priority => 1;

  MyServices myServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedPreferences.getString("step") == "2") {
      return const RouteSettings(name: AppRoute.home);
    }
    if (myServices.sharedPreferences.getString("step") == "1") {
      return const RouteSettings(name: AppRoute.login);
    }

    return null;
  } 



  
}

  // int? get priority => 1;

  // MyServices myServices = Get.find();

  // @override
  // RouteSettings? redirect(String? route) {

  // final step = myServices.box.read("step");

  //   print("DEBUG step => $step"); 👈 للطباعة في الـ log

  //   if (step == "1") {
  //     return const RouteSettings(name: AppRoute.login);
  //   }
  //   if (step == "2") {
  //     return const RouteSettings(name: AppRoute.home);
  //   }
  //   return null;  null = يفتح Onboarding أول مرة بس
  // }

  
  
