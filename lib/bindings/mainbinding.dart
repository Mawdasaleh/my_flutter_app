import 'package:flutter_application_1/controller/cart_controller.dart';
import 'package:flutter_application_1/controller/home_controller.dart';
import 'package:flutter_application_1/controller/homescreen_controller.dart';
import 'package:flutter_application_1/controller/productdetails_controller.dart';
import 'package:get/get.dart';

class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomescreenControllerImp());
     Get.lazyPut<HomeControllerImp>(() => HomeControllerImp());
  }
}
