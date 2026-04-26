import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/address/adddetails_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/view/widget/auth/customtextform.dart';
import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class AddressAddDetails extends StatelessWidget {
  const AddressAddDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AddAddressDetailsController controller = Get.put(
      AddAddressDetailsController(),
    );
    return Scaffold(
      backgroundColor: AppColor.backgroundcolor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(95),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              color: const Color(0xffEB5996),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.18),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),
          centerTitle: true,
          title: const Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text(
              'add details address',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          leading: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () {
                Get.toNamed(AppRoute.addressadd);
              },
            ),
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(15),
        child: GetBuilder<AddAddressDetailsController>(
          builder: (controller) => HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: ListView(
              children: [
                CustomTextFormAuth(
                  hinttext: "city",
                  labeltext: "city",
                  iconData: Icons.location_searching_rounded,
                  mycontroller: controller.city,
                  valid: (val) {},
                  isNumber: false,
                ),
                CustomTextFormAuth(
                  hinttext: "street",
                  labeltext: "street",
                  iconData: Icons.streetview,
                  mycontroller: controller.street,
                  valid: (val) {},
                  isNumber: false,
                ),
                CustomTextFormAuth(
                  hinttext: "name",
                  labeltext: "name",
                  iconData: Icons.near_me,
                  mycontroller: controller.name,
                  valid: (val) {},
                  isNumber: false,
                ),
                CustomTextFormAuth(
                  hinttext: "phone",
                  labeltext: "phone",
                  iconData: Icons.phone,
                  mycontroller: controller.phone,
                  valid: (val) {},
                  isNumber: true,
                ),
                Custoumbutton(
                  text: "Add",
                  onPressed: () {
                    controller.addAddress();
                  },

                  height: 50,

                  textcolor: AppColor.backgroundcolor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
