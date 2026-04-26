import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/auth/signup_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/function/alertexitapp.dart';
import 'package:flutter_application_1/core/function/validinput.dart';

import 'package:flutter_application_1/view/widget/auth/customtextbody.dart';
import 'package:flutter_application_1/view/widget/auth/customtextform.dart';
import 'package:flutter_application_1/view/widget/auth/customtexttitle.dart';

import 'package:flutter_application_1/view/widget/auth/textsignup.dart';

import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';

import 'package:get/get.dart';

class Signup extends StatelessWidget {
  Signup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(SignUpControllerImp());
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
      body: PopScope(
        onPopInvokedWithResult: (canPop, result) async {
          await alertExitApp();
        },
        child: GetBuilder<SignUpControllerImp>(
          builder: (controller) => HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              child: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    const SizedBox(height: 20),
                    CustomTextTitleAuth(text: "10".tr),
                    const SizedBox(height: 10),
                    CustomTextBodyAuth(text: "39".tr),
                    const SizedBox(height: 15),
                    CustomTextFormAuth(
                      isNumber: false,

                      valid: (val) {
                        return validInput(val!, 3, 20, "username");
                      },
                      mycontroller: controller.username,
                      hinttext: "23".tr,
                      iconData: Icons.person_3_outlined,
                      labeltext: "20".tr,
                    ),
                    CustomTextFormAuth(
                      isNumber: false,

                      valid: (val) {
                        return validInput(val!, 5, 40, "email");
                      },
                      mycontroller: controller.email,
                      hinttext: "12".tr,
                      iconData: Icons.email_outlined,
                      labeltext: "18".tr,
                    ),

                    CustomTextFormAuth(
                      isNumber: true,

                      valid: (val) {
                        return validInput(val!, 10, 10, "phone");
                      },
                      mycontroller: controller.phone,
                      hinttext: "22".tr,
                      iconData: Icons.phone_android_outlined,
                      labeltext: "21".tr,
                    ),

                    CustomTextFormAuth(
                      isNumber: false,
                      valid: (val) {
                        return validInput(val!, 5, 30, "password");
                      },
                      mycontroller: controller.password,
                      hinttext: "13".tr,
                      iconData: Icons.lock_outline,
                      labeltext: "19".tr,
                    ),

                    SizedBox(height: 10),
                    Custoumbutton(
                      text: "17".tr,
                      onPressed: () {
                        controller.signUp();
                      },
                      height: 40,
                      color: AppColor.lightprimaryColor,
                      textcolor: AppColor.primaryColor,
                    ),
                    const SizedBox(height: 10),
                    CustomTextSignUpOrSignIn(
                      textone: "25".tr,
                      texttwo: "26".tr,
                      onTap: () {
                        controller.goToLogin();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
