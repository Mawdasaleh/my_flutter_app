import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/data/datasource/remote/auth/verifysignupdata.dart';
import 'package:get/get.dart';

abstract class VerifyCodeSignUpController extends GetxController {
  checkCode();
  goToSuccessSignUp(String verfiyCodeSignUp);
}

class VerifyCodeSignUpControllerImp extends VerifyCodeSignUpController {
VerfiyCodeSignUpData verfiyCodeSignUpData = VerfiyCodeSignUpData(Get.find());
 

  String? email;

   StatusRequest statusRequest = StatusRequest.none ;

  @override
  checkCode() {}

  @override
  goToSuccessSignUp(verfiyCodeSignUp) async {
     statusRequest = StatusRequest.loading;
    update();
    var response = await verfiyCodeSignUpData.verifydata(email!,verfiyCodeSignUp); 
     statusRequest = handlingData(response);
     if (StatusRequest.success == statusRequest) {
      if (response["status"] == "success") { 
        print("-------------------------- ysssssss");
        Get.offNamed(AppRoute.successSignup);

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
  void onInit() {
    email = Get.arguments['email'];
    print("---------------------$email");
    super.onInit();
   }

   reSend(){
       verfiyCodeSignUpData.resendData(email!); 
   }
 
}