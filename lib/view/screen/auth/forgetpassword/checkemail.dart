import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/auth/forgetpassword.dart/checkemail_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/function/validinput.dart';
import 'package:flutter_application_1/view/widget/auth/customtextbody.dart';
import 'package:flutter_application_1/view/widget/auth/customtextform.dart';
import 'package:flutter_application_1/view/widget/auth/customtexttitle.dart';
import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';
import 'package:get/get.dart';

class Forgetpassword extends StatelessWidget {
  const Forgetpassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetPasswordControllerImp());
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
          // child:
          GetBuilder<ForgetPasswordControllerImp>(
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
                      CustomTextTitleAuth(text: "27".tr),
                      const SizedBox(height: 10),
                      CustomTextBodyAuth(text: "29".tr),
                      const SizedBox(height: 15),
                      CustomTextFormAuth(
                        isNumber: false,

                        valid: (val) {
                          return validInput(val!, 5, 40, "email");
                        },
                        mycontroller: controller.email,
                        hinttext: "12".tr,
                        iconData: Icons.email_outlined,
                        labeltext: "18".tr,
                        // mycontroller: ,
                      ),
                      // GetBuilder<LoginControllerImp>(
                      //   builder: (controller) =>
                      //

                      // SizedBox(height: 10,),
                      Spacer(),
                      Custoumbutton(
                        text: "30".tr,
                        onPressed: () {
                          controller.checkemail();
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
