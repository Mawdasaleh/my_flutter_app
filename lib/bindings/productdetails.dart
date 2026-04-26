import 'package:flutter_application_1/controller/productdetails_controller.dart';
import 'package:get/get.dart';

class Product extends Bindings {
  @override
  void dependencies() {
    
    Get.put(ProductDetailsControllerImp(), permanent: true);
  }
}
