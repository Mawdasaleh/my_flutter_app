import 'package:flutter_application_1/controller/cart_controller.dart';

import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:flutter_application_1/data/datasource/remote/cart/cartdata.dart';
import 'package:flutter_application_1/data/model/itemsmodel.dart';
import 'package:get/get.dart';

abstract class ProductDetailsController extends GetxController {}

class ProductDetailsControllerImp extends ProductDetailsController {
  CartController cartController = Get.find();
  late ItemsModel itemsModel;

  Cartdata cartData = Cartdata(Get.find());

  // late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  //int countitems = 0;
  // initData() async {

  // statusRequest = StatusRequest.loading;
  // update();

  // try {
  // itemsModel = Get.arguments["itemsmodel"];

  // countitems = await getCountItems(itemsModel.itemsId!);
  // update();
  //  statusRequest = StatusRequest.success;
  // } catch (e) {
  ////  print(" initData error: $e");
  // statusRequest = StatusRequest.failure;
  // }

  //  update();
  //}

  // getCountItems(String itemsid) async {
  //   statusRequest = StatusRequest.loading;
  //  update();
  // var response = await cartData.getCountCart(
  //  myServices.sharedPreferences.getString("id")!,
  //  itemsid,
  //);
  //print("=============================== Controller $response ");
  //statusRequest = handlingData(response);
  //if (StatusRequest.success == statusRequest) {
  // Start backend
  //  if (response['status'] == "success") {
  //  int countitems = 0;
  //  countitems = int.parse(response['data']);
  //  print("==================================");
  //  print("$countitems");
  //  return countitems;
  // data.addAll(response['data']);
  //} else {
  // statusRequest = StatusRequest.failure;
  //  }

  // End
  // }
  // update();
  //}

  // addItems(String itemsid) async {
  // statusRequest = StatusRequest.loading;
  // update();
  // var response = await cartData.addCart(
  //   myServices.sharedPreferences.getString("id")!,
  //  itemsid,
  // );
  // print("=============================== Controller $response ");
  // statusRequest = handlingData(response);
  // if (StatusRequest.success == statusRequest) {
  // Start backend
  //  if (response['status'] == "success") {
  //   Get.rawSnackbar(
  //   title: "اشعار",
  //  messageText: const Text("تم اضافة المنتج الى السلة "),
  // );

  //  } else {
  //   statusRequest = StatusRequest.failure;
  //  }
  // End
  // }
  //  update();
  // }

  // deleteitems(String itemsid) async {
  /// statusRequest = StatusRequest.loading;
  //update();

  //var response = await cartData.deleteCart(
  //  myServices.sharedPreferences.getString("id")!,
  //  itemsid,
  //);
  // print("=============================== Controller $response ");
  // statusRequest = handlingData(response);
  // if (StatusRequest.success == statusRequest) {
  // Start backend
  // if (response['status'] == "success") {
  //  Get.rawSnackbar(
  //    title: "اشعار",
  //   messageText: const Text("تم ازالة المنتج من السلة "),
  //);

  // } else {
  // statusRequest = StatusRequest.failure;
  //  }
  // End
  //}
  // update();
  //}

  //List subitems = [
  // {"name": "red", "id": 1, "active": '0'},
  // {"name": "yallow", "id": 2, "active": '0'},
  //  {"name": "black", "id": 3, "active": '1'},
  //];
  // int get countitems {
  //   final item = cartController.data.firstWhereOrNull(
  //    (e) => e.itemsId == itemsModel.itemsId,
  // );

  // return item == null ? 0 : int.parse(item.countitems!);
  //}

  add() async {
    cartController.add(
      itemsModel.itemsId!,
      itemModel: itemsModel, // ✅ مهم جدًا
    );
  }

  remove() async {
    await cartController.delete(itemsModel.itemsId!, itemModel: itemsModel);
  }

  @override
  void onInit() {
    itemsModel = Get.arguments["itemsmodel"];
    //initData();
    super.onInit();
  }
}


// abstract class Productdetailscontrolller extends GetxController {}

// class ProductdetailscontrolllerImp extends Productdetailscontrolller {
//   late ItemsModel temsModel;
//   Cartdata cartData = Cartdata(Get.find());
//   int countitems = 0;
//   MyServices myServices = Get.find();
//   late StatusRequest statusRequest;
//   final CarouselSliderController carouselController =
//       CarouselSliderController();
//   var currentIndex = 0.obs;

//   final List<String> productImages = const [
//     "assets/images/b1.png",
//     "assets/images/b2.png",
//     "assets/images/b3.png",
//   ];
//   additems(String itemsid) async {
//     statusRequest = StatusRequest.loading;
//     update();
//     var response = await cartData.addCart(
//       myServices.sharedPreferences.getString("id")!,
//       itemsid,
//     );
//     print("=============================== Controller $response ");
//     statusRequest = handlingData(response);
//     if (StatusRequest.success == statusRequest) {
//       // Start backend
//       if (response['status'] == "success") {
//         Get.rawSnackbar(
//           title: "اشعار",
//           messageText: const Text("تم اضافة المنتج الى السلة "),
//         );
//         // data.addAll(response['data']);
//       } else {
//         statusRequest = StatusRequest.failure;
//       }
//       // End
//     }
//     update();
//   }

//   delete(String itemsid) async {
//     statusRequest = StatusRequest.loading;
//     update();
//     var response = await cartData.deleteCart(
//       myServices.sharedPreferences.getString("id")!,
//       itemsid,
//     );
//     print("=============================== Controller $response ");
//     statusRequest = handlingData(response);
//     if (StatusRequest.success == statusRequest) {
//       // Start backend
//       if (response['status'] == "success") {
//         Get.rawSnackbar(
//           title: "اشعار",
//           messageText: const Text("تم حزف المنتج من السلة "),
//         );
//         // data.addAll(response['data']);
//       } else {
//         statusRequest = StatusRequest.failure;
//       }
//       // End
//     }
//     update();
//   }

  
//   getCountItems(String itemsid) async {
//     statusRequest = StatusRequest.loading;
//     update();
//     var response = await cartData.getCountCart(
//       myServices.sharedPreferences.getString("id")!,
//       itemsid,
//     );
//     print("=============================== Controller $response ");
//     statusRequest = handlingData(response);
//     if (StatusRequest.success == statusRequest) {
//       // Start backend
//       if (response['status'] == "success") {
//         int countitems = 0;
//         countitems = int.parse(response['data']);
//         print("==================================");
//         print("$countitems");
//         return countitems;
//         // data.addAll(response['data']);
//       } else {
//         statusRequest = StatusRequest.failure;
//       }
//       // End
//     }
//   }
//   // Future<int> getCountItems(String itemsid) async {
//   //   try {
//   //     var response = await cartData.getCountCart(
//   //       myServices.sharedPreferences.getString("id")!,
//   //       itemsid,
//   //     );

//   //     print(" getCountItems response = $response");

//   //     if (response == null) {
//   //       return 0;
//   //     }

//   //     if (response['status'] == "success") {
//   //       return int.parse(response['data'].toString());
//   //     } else {
//   //       return 0;
//   //     }
//   //   } catch (e) {
//   //     print(" getCountItems error: $e");
//   //     return 0;
//   //   }
//   // }

//   add() {
//     additems(temsModel.itemsId!);
//     countitems++;
//     update();
//   }

//   remove() {
//     if (countitems > 0) {
//       delete(temsModel.itemsId!);
//       countitems--;
//       update();
//     }
//   }

//   void updateIndex(int index) {
//     currentIndex.value = index;
//   }

//   void goToPage(int index) {
//     carouselController.animateToPage(index);
//     updateIndex(index);
//   }

//   initData() async {
//     statusRequest = StatusRequest.loading;
//     update();

//     try {
//       temsModel = Get.arguments["model"];

//       countitems = await getCountItems(temsModel.itemsId!);

//       statusRequest = StatusRequest.success;
//     } catch (e) {
//       print(" initData error: $e");
//       statusRequest = StatusRequest.failure;
//     }

//     update();
//   }

//   @override
//   void onInit() {
//     initData();

//     super.onInit();
//   }
// }
