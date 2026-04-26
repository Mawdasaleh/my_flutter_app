import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/auth/forgetpassword.dart/resetpassword_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/function/validinput.dart';
import 'package:flutter_application_1/view/widget/auth/customtextbody.dart';
import 'package:flutter_application_1/view/widget/auth/customtextform.dart';
import 'package:flutter_application_1/view/widget/auth/customtexttitle.dart';
import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';
import 'package:get/get.dart';

class Resetpassword extends StatelessWidget {
  const Resetpassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(ResetpasswordControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundcolor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        // title: Text("39".tr,
        //     style: Theme.of(context)
        //         .textTheme
        //         .headlineSmall!
        //         .copyWith(color: AppColor.color5)),
      ),
      body:
          // WillPopScope(
          // onWillPop: alertExitApp,
          GetBuilder<ResetpasswordControllerImp>(
            builder: (controller) => HandlingDataRequest(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 30,
                ),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      const SizedBox(height: 20),
                      CustomTextTitleAuth(text: "35".tr),
                      const SizedBox(height: 10),
                      CustomTextBodyAuth(text: "34".tr),
                      const SizedBox(height: 15),

                      CustomTextFormAuth(
                        obscureText: controller.isshowpassword,
                        onTapIcon: () {
                          controller.showPassword();
                        },

                        isNumber: false,
                        valid: (val) {
                          return validInput(val!, 5, 30, "password");
                        },
                        mycontroller: controller.password,
                        hinttext: "13".tr,
                        iconData: Icons.lock_outline,
                        labeltext: "19".tr,
                      ),

                      CustomTextFormAuth(
                        obscureText: controller.isshowpassword,
                        onTapIcon: () {
                          controller.showPassword();
                        },

                        isNumber: false,
                        valid: (val) {
                          return validInput(val!, 5, 30, "password");
                        },
                        mycontroller: controller.repassword,
                        hinttext: "43".tr,
                        iconData: Icons.lock_outline,
                        labeltext: "42".tr,
                      ),

                      SizedBox(height: 10),
                      Custoumbutton(
                        text: "33".tr,
                        onPressed: () {
                          controller.goToSuccessresetpassword();
                        },
                        height: 40,
                        color: AppColor.lightprimaryColor,
                        textcolor: AppColor.primaryColor,
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }
}
