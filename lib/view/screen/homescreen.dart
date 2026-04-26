import 'package:flutter/material.dart';

import 'package:flutter_application_1/controller/homescreen_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/routes.dart';

import 'package:flutter_application_1/view/widget/home/custombuttonappbarnav.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Get.put(HomescreenControllerImp());
    return GetBuilder<HomescreenControllerImp>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColor.backgroundcolor,
          floatingActionButton: FloatingActionButton(
            backgroundColor: AppColor.backgroundcolor,
            focusColor: AppColor.backgroundcolor,
            hoverColor: AppColor.backgroundcolor,
            shape: CircleBorder(),
            onPressed: () {
              Get.toNamed(AppRoute.cartview);
            },
            child: Icon(
              Icons.shopping_cart,
              color: AppColor.primaryColor,
              size: 30,
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: Custombuttonappbarnav(),
          body: controller.listpage.elementAt(controller.curentpage),
        );
      },
    );
  }
}
