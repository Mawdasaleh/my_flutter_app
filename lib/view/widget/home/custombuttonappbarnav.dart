import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/homescreen_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/view/widget/home/buttonappbar.dart';
import 'package:get/get.dart';

class Custombuttonappbarnav extends StatelessWidget {
  const Custombuttonappbarnav({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomescreenControllerImp>(
      builder: (controller) {
        return BottomAppBar(
          elevation: 20,
          shadowColor: AppColor.color3,
          height: 70,
          color: AppColor.backgroundcolor,
          shape: CircularNotchedRectangle(),
          notchMargin: 5,

          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...List.generate(controller.listpage.length + 1, (index) {
                int i = index > 2 ? index - 1 : index;
                return index == 2
                    ? Spacer()
                    : Custombuttonappbar(
                        icon: controller.listicon[i],
                        onpressed: () {
                          controller.changepag(i);
                        },

                        textbutton: controller.listbuttontext[i],
                        active: controller.curentpage == i ? true : false,
                      );
              }),
            ],
          ),
        );
      },
    );
  }
}
