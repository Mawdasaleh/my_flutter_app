import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/auth/forgetpassword.dart/successresetpassword_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';
import 'package:get/get.dart';

class SuccessResetPassword extends StatelessWidget {
  const SuccessResetPassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller = Get.put(
      SuccessResetPasswordControllerImp(),
    );
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        title: Text(
          '32'.tr,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(color: AppColor.color3),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Center(
              child: Icon(
                Icons.check_circle_outline,
                size: 200,
                color: AppColor.primaryColor,
              ),
            ),
            Text(
              "37".tr,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontSize: 30),
            ),
            Text("36".tr),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: Custoumbutton(
                text: "31".tr,
                onPressed: () {
                  controller.goToPageLogin();
                },
                height: 40,
                color: AppColor.lightprimaryColor,
                textcolor: AppColor.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
