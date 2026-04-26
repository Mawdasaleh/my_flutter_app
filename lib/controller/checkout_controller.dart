import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/data/datasource/remote/checkout_date.dart';
import 'package:get/get.dart';

import '../core/class/statusrequest.dart';
import '../core/services/myservises.dart';
import '../data/datasource/remote/address_data.dart';
import '../data/model/addressmodel.dart';

class CheckoutController extends GetxController {
  AddressData addressData = Get.put(AddressData(Get.find()));

  CheckoutData checkoutData = Get.put(CheckoutData(Get.find()));

  MyServices myServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  String? paymentMethod;
  String? deliveryType;
  String addressid = "0";
  String couponid = "0";
  // String? coupondiscount;

  List<AddressModel> dataaddress = [];
  double priceorders = 0.0;
  int coupondiscount = 0;
  choosePaymentMethod(String val) {
    paymentMethod = val;
    update();
  }

  chooseDeliveryType(String val) {
    deliveryType = val;
    update();
  }

  chooseShippingAddress(String val) {
    addressid = val;
    update();
  }

  getShippingAddress() async {
    statusRequest = StatusRequest.loading;

    var response = await addressData.getData(
      myServices.sharedPreferences.getString("id")!,
    );

    print("=============================== Controller $response ");

    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['statuss'] == "success") {
        List listdata = response['data'];
        dataaddress.addAll(listdata.map((e) => AddressModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.success;
      }
    }
    update();
  }

  checkout() async {
    if (paymentMethod == null) {
      return Get.snackbar("Error", "Please select a payment method");
    }
    if (deliveryType == null) {
      return Get.snackbar("Error", "Please select a order Type");
    }

    statusRequest = StatusRequest.loading;

    update();

    Map data = {
      "usersid": myServices.sharedPreferences.getString("id"),
      "addressid": addressid,
      "orderstype": deliveryType,
      "pricedelivery": "10",
      "ordersprice": priceorders.toString(),
      "couponid": couponid,
      "coupondiscount": coupondiscount.toString(),
      "paymentmethod": paymentMethod,
    };

    var response = await checkoutData.checkout(data);

    print("=============================== Controller $response ");

    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        Get.offAllNamed(AppRoute.homescreen);
        Get.snackbar("Success", "the order was successfully");
      } else {
        statusRequest = StatusRequest.none;
        Get.snackbar("Error", "try again");
      }
      // End
    }
    update();
  }

  @override
  void onInit() {
    final args = Get.arguments ?? {};

    couponid = args['couponid']?.toString() ?? "0";

    priceorders = double.tryParse(args['priceorder']?.toString() ?? "0") ?? 0.0;

    coupondiscount =
        int.tryParse(args['discountcoupon']?.toString() ?? "0") ?? 0;
    //  final args = Get.arguments ?? {};
    //  couponid = args['couponid'];
    //  priceorders = args['priceorder'];
    //  coupondiscount =
    //    int.tryParse(args['discountcoupon']?.toString() ?? "0") ?? 0;
    //coupondiscount = args['discountcoupon'];

    getShippingAddress();
    super.onInit();
  }
}
