import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/auth/login_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/function/alertexitapp.dart';
import 'package:flutter_application_1/core/function/validinput.dart';

import 'package:flutter_application_1/view/widget/auth/customtextbody.dart';
import 'package:flutter_application_1/view/widget/auth/customtextform.dart';
import 'package:flutter_application_1/view/widget/auth/customtexttitle.dart';
import 'package:flutter_application_1/view/widget/auth/logoauth.dart';
import 'package:flutter_application_1/view/widget/auth/textsignup.dart';

import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';

import 'package:get/get.dart';

class Login extends StatelessWidget {
  Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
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
        child: GetBuilder<LoginControllerImp>(
          builder: (controller) => HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              child: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    const LogoAuth(),
                    const SizedBox(height: 20),
                    CustomTextTitleAuth(text: "10".tr),
                    const SizedBox(height: 10),
                    CustomTextBodyAuth(text: "11".tr),
                    const SizedBox(height: 15),
                    CustomTextFormAuth(
                      isNumber: false,

                      valid: (val) {
                        return validInput(val!, 3, 40, "email");
                      },
                      mycontroller: controller.email,
                      hinttext: "12".tr,
                      iconData: Icons.email_outlined,
                      labeltext: "18".tr,
                    ),
                    GetBuilder<LoginControllerImp>(
                      builder: (controller) => CustomTextFormAuth(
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
                        iconData: controller.isshowpassword
                            ? Icons.lock
                            : Icons.face_unlock_outlined,
                        labeltext: "19".tr,
                      ),
                    ),
                    // GetBuilder<LoginControllerImp>(
                    // builder: (controller) =>
                    InkWell(
                      onTap: () {
                        controller.goToForgetPassword();
                      },
                      child: Text("14".tr, textAlign: TextAlign.right),
                    ),
                    // ),
                    SizedBox(height: 10),
                    Custoumbutton(
                      text: "15".tr,
                      onPressed: () {
                        controller.login();
                      },
                      height: 40,
                      color: AppColor.lightprimaryColor,
                      textcolor: AppColor.primaryColor,
                    ),
                    const SizedBox(height: 10),
                    CustomTextSignUpOrSignIn(
                      textone: "16".tr,
                      texttwo: "17".tr,
                      onTap: () {
                        controller.goToSignUp();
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
