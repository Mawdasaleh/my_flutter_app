import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:flutter_application_1/data/datasource/remote/cart/cartdata.dart';
import 'package:flutter_application_1/data/model/couponmodel.dart';
import 'package:flutter_application_1/data/model/cartmodel.dart';

import 'package:flutter_application_1/data/model/itemsmodel.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  // String? couponid;
  Cartdata cartdata = Cartdata(Get.find());
  // var statusRequest = StatusRequest.none.obs;
  // var data = <CartModel>[].obs;
  /////////var totalcountitems = 0.obs;
  // var priceorders = 0.0.obs;
  // var discountcoupon = 0.obs;
  //var couponname = RxnString();
  late StatusRequest statusRequest;
  TextEditingController? controllercoupon;
  MyServices myServices = Get.find();
  int discountcoupon = 0;
  String? couponname;
  String? couponid;
  double priceorders = 0.0;

  List<CartModel> data = [];

  int totalcountitems = 0;
  CouponModel? couponModel;
  add(String itemsid, {ItemsModel? itemModel}) async {
    // statusRequest = StatusRequest.loading;
    // update();
    int index = data.indexWhere((e) => e.itemsId == itemsid);

    // 🟢 1. Optimistic UI (فقط الكمية)
    if (index != -1) {
      data[index].countitems = (int.parse(data[index].countitems!) + 1)
          .toString();
    } else {
      data.add(
        CartModel(
          itemsId: itemsid,
          countitems: "1",
          itemsprice: itemModel?.itemsPrice ?? "0",
          itemsName: itemModel?.itemsName,
        ),
      );
    }

    update(); // ✅ تحديث UI فورًا

    // 🟢 2. API (دائمًا)

    var response = await cartdata.addCart(
      myServices.sharedPreferences.getString("id")!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text("تم اضافة المنتج الى السلة "),
        );
        await refreshPage();
      } else {
        if (index != -1) {
          data[index].countitems = (int.parse(data[index].countitems!) - 1)
              .toString();
        } else {
          data.removeWhere((e) => e.itemsId == itemsid);
        }

        update();

        statusRequest = StatusRequest.failure;
        update();
      }
      // End
    }
    update();
  }

  delete(String itemsid, {ItemsModel? itemModel}) async {
    //statusRequest = StatusRequest.loading;
    // update();
    int index = data.indexWhere((e) => e.itemsId == itemsid);

    // 🟢 1. Optimistic UI (فقط تحديث الشكل)
    if (index != -1) {
      int currentCount = int.parse(data[index].countitems!);

      if (currentCount > 1) {
        // تقليل الكمية
        data[index].countitems = (currentCount - 1).toString();
      } else {
        // حذف المنتج
        data.removeAt(index);
      }

      update(); // 🔥 تحديث فوري للواجهة
    }

    var response = await cartdata.deleteCart(
      myServices.sharedPreferences.getString("id")!,
      itemsid,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text("تم حزف المنتج من السلة "),
        );
        await refreshPage();
      } else {
        if (index != -1) {
          // رجّع حالة بسيطة فقط
          data[index].countitems = (int.parse(data[index].countitems!) + 1)
              .toString();
        }

        update();
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  goToPageCheckout() {
    if (data.isEmpty) return Get.snackbar("تنبيه", "السله فارغه");
    Get.toNamed(
      AppRoute.checkout,
      arguments: {
        "couponid": couponid ?? "0",
        "priceorder": priceorders,
        "discountcoupon": discountcoupon,
      },
    );
  }

  resetVarCart() {
    totalcountitems = 0;
    priceorders = 0.0;
    data.clear();
  }

  refreshPage() {
    resetVarCart();
    view();
  }

  view() async {
    statusRequest = StatusRequest.loading;
    update();

    try {
      var response = await cartdata.viewCart(
        myServices.sharedPreferences.getString("id")!,
      );

      print("=============================== Controller $response ");

      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.success) {
        if (response['status'] == "success") {
          if (response['datacart']['status'] == 'success') {
            List dataresponse = response['datacart']['data'];
            Map dataresponsecountprice = response['countprice'];

            data.clear();
            data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));

            totalcountitems = int.parse(dataresponsecountprice['totalcount']);

            priceorders = double.parse(dataresponsecountprice['totalprice']);
          } else {
            statusRequest = StatusRequest.failure;
          }
        } else {
          statusRequest = StatusRequest.failure;
        }
      }
    } catch (e) {
      print("ERROR: $e");
      statusRequest = StatusRequest.failure;
    }

    update();
  }

  checkcoupon() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await cartdata.checkCoupon(controllercoupon!.text);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        Map<String, dynamic> datacoupon = response['data'];
        couponModel = CouponModel.fromJson(datacoupon);
        discountcoupon = int.parse(couponModel!.couponDiscount!);
        couponname = couponModel!.couponName;
        couponid = couponModel!.couponId!;
      } else {
        statusRequest = StatusRequest.failure;
        discountcoupon = 0;
        couponname = null;
        couponid = null;
        Get.snackbar("Warning", "Coupon Not Valid");
      }
      // End
    }
    update();
  }

  getTotalPrice() {
    return (priceorders - priceorders * discountcoupon / 100);
  }

  @override
  void onInit() {
    controllercoupon = TextEditingController();
    view();
    super.onInit();
  }

  // @override
  //// void onReady() {
  // view(); // يتم تنفيذها بعد بناء الواجهة
  // super.onReady();
  // }
}
