import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/data/datasource/remote/forgetpassword/checkemail.dart';
import 'package:get/get.dart';

abstract class ForgetPasswordController extends GetxController {
  checkemail();

}
class ForgetPasswordControllerImp extends ForgetPasswordController{
  GlobalKey<FormState> formstate= GlobalKey<FormState>();
late TextEditingController email;
CheckEmailData  checkEmailData = CheckEmailData(Get.find());
StatusRequest statusRequest = StatusRequest.none;


 
  
  @override
  checkemail() async {
 
  if(formstate.currentState!.validate()){
  Get.toNamed(AppRoute.verifyCode);
statusRequest = StatusRequest.loading;
      update();
      var response = await checkEmailData.postdata(email.text);
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.offNamed(AppRoute.verifyCode,arguments:{"email":email.text});
        } else {
          Get.defaultDialog(
              title: "ُWarning", middleText: "Email not found");
          statusRequest = StatusRequest.failure;
        }
      }
      update();
  }
  
  
  }


  @override
  void onInit() {
    email=TextEditingController();
    super.onInit();
  }
        
        @override
  void dispose() {
    email.dispose();
    super.dispose();
  }
}