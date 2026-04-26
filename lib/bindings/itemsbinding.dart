import 'package:flutter_application_1/controller/items_controller.dart';
import 'package:get/get.dart';

class ItemslBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ItemsControllerImp());
  }
}
