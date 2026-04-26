import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/auth/forgetpassword.dart/verfiycode_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/view/widget/auth/customtextbody.dart';
import 'package:flutter_application_1/view/widget/auth/customtexttitle.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class Verifycode extends StatelessWidget {
  Verifycode({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(VerfiycodeControllerImp());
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
          GetBuilder<VerfiycodeControllerImp>(
            builder: (controller) => HandlingDataRequest(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 30,
                ),

                // key: controller.formstate,
                child: ListView(
                  children: [
                    const SizedBox(height: 20),
                    CustomTextTitleAuth(text: "40".tr),
                    const SizedBox(height: 10),
                    CustomTextBodyAuth(text: "41".tr),
                    const SizedBox(height: 10),

                    OtpTextField(
                      fieldWidth: 50,
                      borderRadius: BorderRadius.circular(10),
                      numberOfFields: 5,
                      borderColor: AppColor.primaryColor,
                      showFieldAsBox: true,
                      onCodeChanged: (value) {},
                      onSubmit: (Verificationcode) {
                        controller.goToRessetpassword(Verificationcode);
                      },
                    ),

                    // GetBuilder<LoginControllerImp>(
                    //   builder: (controller) =>
                    //
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
