import 'package:flutter_application_1/controller/cart_controller.dart';
import 'package:flutter_application_1/core/class/crud.dart';
import 'package:get/get.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
    Get.put(CartController(), permanent: true);
  }
}
