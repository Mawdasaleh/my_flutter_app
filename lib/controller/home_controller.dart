import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';

import 'package:flutter_application_1/data/datasource/remote/homedata.dart';
import 'package:flutter_application_1/data/model/itemsmodel.dart';
import 'package:get/get.dart';

abstract class HomeController extends SearchMixController {
  getdata();
  goToItems(List categories, int selectedCat, String categryid);
}

class HomeControllerImp extends HomeController {
  final List<List<Color>> gradients = [
    [Colors.greenAccent, Colors.teal],
    [Colors.red.shade200, Colors.red.shade400],
    [Colors.purpleAccent, Colors.deepPurple],
    [Colors.yellowAccent, Colors.orange],

    //[Colors.pinkAccent, Colors.pink],//
  ];
  final carouselCurentIndex = 0.obs;
  void updatePageIndicatr(index) {
    carouselCurentIndex.value = index;
  }

  Homedata testData = Homedata(Get.find());

  List categoriess = [];
  List offer = [];

  @override
  getdata() async {
    statusRequest = StatusRequest.loading;
    var response = await testData.getData();
    print("=============================== Controller $response");

    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        if (response['categories']['status'] == 'success') {
          //categories.addAll(response['data']['categories']);//
          categoriess.addAll(response['categories']['data']);
        }
        offer.addAll(response['offers']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  @override
  void onInit() {
    search = TextEditingController();
    getdata();
    super.onInit();
  }

  @override
  goToItems(categories, selectedcat, categryid) {
    Get.toNamed(
      AppRoute.item,
      arguments: {
        "cat": categories,
        "selected": selectedcat,
        "catd": categryid,
      },
    );
  }

  goToPageProductDetails(ItemsModel itemsModel) {
    Get.toNamed(AppRoute.details, arguments: {"model": itemsModel});
  }
}

class SearchMixController extends GetxController {
  List<ItemsModel> listdata = [];

  late StatusRequest statusRequest;
  Homedata homedata = Homedata(Get.find());

  searchData() async {
    statusRequest = StatusRequest.loading;
    var response = await homedata.searchData(search!.text);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        listdata.clear();
        List responsedata = response['data'];
        listdata.addAll(responsedata.map((e) => ItemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  bool isSearch = false;
  TextEditingController? search;
  checkSearch(val) {
    if (val == "") {
      statusRequest = StatusRequest.none;
      isSearch = false;
    }
    update();
  }

  onSearchItems() {
    isSearch = true;
    searchData();
    update();
  }
}
