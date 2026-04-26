import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:flutter_application_1/data/datasource/remote/favoriteview.dart';
import 'package:flutter_application_1/data/model/favoritemodel.dart';
import 'package:get/get.dart';
// import 'package:flutter_application_1/core/class/statusrequest.dart';
// import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
// import 'package:flutter_application_1/core/services/myservises.dart';
// import 'package:flutter_application_1/data/datasource/remote/favoritedata.dart';
// import 'package:get/get.dart';

class FavoriteviewController extends GetxController {
  MyfavoriteData favoriteData = MyfavoriteData(Get.find());

  List<MyfavorieModel> data = [];

  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  getdata() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await favoriteData.getData(
      myServices.sharedPreferences.getString("id")!,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        List resonsedata = response['data'];
        data.addAll(resonsedata.map((e) => MyfavorieModel.fromJson(e)));
        // data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  deleteFromFavorite(String favroiteid) {
    // data.clear();
    // statusRequest = StatusRequest.loading;
    var response = favoriteData.deleteData(favroiteid);
    data.removeWhere((element) => element.favoritteId == favroiteid);
    update();
  }

  @override
  void onInit() {
    getdata();
    super.onInit();
  }
}

//   removeFavorite(String itemsid) async {
//     data.clear();
//     statusRequest = StatusRequest.loading;
//     var response = await favoriteData.deletefavorite(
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
//           messageText: const Text("تم حذف المنتج من المفضلة "),
//         );
//         // data.addAll(response['data']);
//       } else {
//         statusRequest = StatusRequest.failure;
//       }
//       // End
//     }
//   }
// }
