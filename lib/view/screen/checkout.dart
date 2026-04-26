import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/checkout_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/imageasseet.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/view/widget/cart/abbbarcart.dart';
import 'package:flutter_application_1/view/widget/checkout/carddeliveerytype.dart';
import 'package:flutter_application_1/view/widget/checkout/cardpaymentmethod.dart';
import 'package:flutter_application_1/view/widget/checkout/cardshippingaddress.dart';
import 'package:get/get.dart';

import '../../core/constant/color.dart';

class Checkout extends StatelessWidget {
  const Checkout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    CheckoutController controller = Get.put(CheckoutController());
    return Scaffold(
      // appBar: AppBar(title: const Text('Checkout')),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: MaterialButton(
          color: AppColor.primaryColor,
          textColor: Colors.white,
          onPressed: () {
            controller.checkout();
          },
          child: const Text(
            "Checkout",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
      body: GetBuilder<CheckoutController>(
        builder: (controller) => HandlingDataView(
          statusRequest: controller.statusRequest,
          widget: Container(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                TopAppbarCart(
                  title: "Checkout",
                  onPressed: () {
                    Get.toNamed(AppRoute.cartview);
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  "Choose Payment Method",
                  style: TextStyle(
                    color: AppColor.color5,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    controller.choosePaymentMethod("0");
                  },
                  child: CardPaymentMethodCheckout(
                    title: "Cash On Delivery",
                    isActive:
                        controller.paymentMethod ==
                            "0" // cash
                        ? true
                        : false,
                  ),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    controller.choosePaymentMethod("1");
                  },
                  child: CardPaymentMethodCheckout(
                    title: "Payment Cards",
                    isActive:
                        controller.paymentMethod ==
                            "1" // Card
                        ? true
                        : false,
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  "Choose Delivery Type",
                  style: TextStyle(
                    color: AppColor.color5,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        controller.chooseDeliveryType("0"); // 0 => Delivery
                      },
                      child: CardDeliveryTypeCheckout(
                        imagename: Imageasseet.delivery,
                        title: "Delivery",
                        active: controller.deliveryType == "0" ? true : false,
                      ),
                    ),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () {
                        controller.chooseDeliveryType("1"); // 1 => recive
                      },
                      child: CardDeliveryTypeCheckout(
                        imagename: Imageasseet.drivethru,
                        title: "Revice",
                        active: controller.deliveryType == "1" ? true : false,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (controller.deliveryType == "0")
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Shipping Address",
                        style: TextStyle(
                          color: AppColor.color5,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...List.generate(
                        controller.dataaddress.length,
                        (index) => InkWell(
                          onTap: () {
                            controller.chooseShippingAddress(
                              controller.dataaddress[index].addressId!,
                            );
                          },
                          child: CardShppingAddressCheckout(
                            title:
                                "${controller.dataaddress[index].addressName}",
                            body:
                                "${controller.dataaddress[index].addressCity} ${controller.dataaddress[index].addressStreet}",
                            isactive:
                                controller.addressid ==
                                    controller.dataaddress[index].addressId
                                ? true
                                : false,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
