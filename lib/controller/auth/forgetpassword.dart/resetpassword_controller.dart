import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/data/datasource/remote/forgetpassword/ressetpassword.dart';
import 'package:get/get.dart';

abstract class ResetpasswordController extends GetxController {
 
  goToSuccessresetpassword();
}
class ResetpasswordControllerImp extends ResetpasswordController{
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
late TextEditingController password;
late TextEditingController repassword;
String?email;
StatusRequest statusRequest = StatusRequest.none;
ResetPasswordData resetPasswordData =ResetPasswordData(Get.find());
  bool isshowpassword = true;
showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }
  
  @override
  goToSuccessresetpassword() async {
    if (password.text != repassword.text) {
      return Get.defaultDialog(
          title: "warning", middleText: "Password Not Match");
    }

     if (formstate.currentState!.validate()) {
  statusRequest = StatusRequest.loading;
      update();
      var response = await resetPasswordData.postdata( email!,password.text);

      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
        
            Get.offNamed(AppRoute.successResetPassword);
       
        } else {
          Get.defaultDialog(
              title: "ُWarning", middleText: "try again");
          statusRequest = StatusRequest.failure;
        }
      }
      update();


  }

  
  }


  @override
  void onInit() {  
    email = Get.arguments['email'];
password= TextEditingController ();
repassword= TextEditingController() ;
  
    super.onInit();
  }
        
        @override
  void dispose() {
    password.dispose();
  repassword.dispose();
   
    super.dispose();
  }
  
 
}