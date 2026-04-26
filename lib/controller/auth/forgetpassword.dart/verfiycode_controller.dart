
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/data/datasource/remote/forgetpassword/verifycode.dart';
import 'package:get/get.dart';

abstract class VerfiycodeController extends GetxController {
checkcode();
  goToRessetpassword(String verifycode);
}
class VerfiycodeControllerImp extends VerfiycodeController {
 String? email;
VerifyCodeForgetPasswordData verifyCodeForgetPasswordData=VerifyCodeForgetPasswordData(Get.find());
StatusRequest statusRequest = StatusRequest.none;

  
  @override
 goToRessetpassword(verifycode) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifyCodeForgetPasswordData.postdata(email!,verifycode); 
     statusRequest = handlingData(response);
     if (StatusRequest.success == statusRequest) {
      if (response["status"] == "success") { 
        print("-------------------------- ysssssss");
        Get.offNamed(AppRoute.resetPassword,arguments: {"email":email});

       }
        else{
         Get.defaultDialog(
             title: "ُWarning",
            middleText: "Verify Code Not Correct");
         statusRequest = StatusRequest.failure;
      }
     update();
     }
     
  }
  
  @override
  checkcode() {
    
  }


   @override
  void onInit() {
    email = Get.arguments['email'];
   
    super.onInit();
   }
    
  
    
  }
        
   
