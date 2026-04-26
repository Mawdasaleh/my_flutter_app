import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/controller/cart_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/view/widget/cart/abbbarcart.dart';
import 'package:flutter_application_1/view/widget/cart/custom_butttomnavigationbar.dart';
import 'package:flutter_application_1/view/widget/cart/customitemscartlist.dart';
import 'package:flutter_application_1/view/widget/cart/topcardcart.dart';
import 'package:get/get.dart';

class Cart extends StatelessWidget {
  const Cart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //  final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.backgroundcolor,
        title: Text('My Cart', style: TextStyle(color: AppColor.primaryColor)),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoute.homescreen);
            },
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColor.primaryColor,
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,

      bottomNavigationBar: GetBuilder<CartController>(
        builder: (controller) => BottomNavgationBarCart(
          controllercoupon: controller.controllercoupon!,
          onApplyCoupon: () {
            controller.checkcoupon();
          },
          price: "${controller.priceorders}",
          shipping: "300",

          totalprice: "${controller.getTotalPrice()}",
          discount: "${controller.discountcoupon}%",
        ),
      ),

      body: GetBuilder<CartController>(
        builder: (controller) {
          return HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: ListView(
              children: [
                //TopAppbarCart(
                //  title: 'My Cart',
                //  onPressed: () {
                //    Get.toNamed(AppRoute.homescreen);
                //  },
                //),
                SizedBox(height: 10),
                TopCardCart(
                  message:
                      "You Have  ${controller.totalcountitems} Items in Your List",
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      ...List.generate(
                        controller.data.length,
                        (index) => CustomItemsCartList(
                          imagename: "${controller.data[index].itemsImagge}",
                          name: "${controller.data[index].itemsName}",
                          price: "${controller.data[index].itemsprice} \$",
                          count: "${controller.data[index].countitems}",
                          onAdd: () async {
                            await controller.add(
                              controller.data[index].itemsId!,
                            );
                            // cartController.refreshPage();
                          },
                          onRemove: () async {
                            await controller.delete(
                              controller.data[index].itemsId!,
                            );
                            // cartController.refreshPage();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
