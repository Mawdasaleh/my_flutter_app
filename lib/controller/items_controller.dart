import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/home_controller.dart';
import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:flutter_application_1/data/datasource/remote/favoritedata.dart';
import 'package:flutter_application_1/data/datasource/remote/items_data.dart';
import 'package:flutter_application_1/data/datasource/remote/offers_data.dart';
import 'package:flutter_application_1/data/model/itemsmodel.dart';
import 'package:flutter_application_1/data/model/offersmodel.dart';
import 'package:get/get.dart';

abstract class ItemsController extends SearchMixController {
  changeCat(val, caid);
  initData();
  getitems(String cagtegoryid);
  goToproductdetails(ItemsModel itemmodel);
}

class ItemsControllerImp extends ItemsController {
  List categories = [];
  int? selectedcat;
  ItemsData itemstdata = ItemsData(Get.find());
  MyServices myServices = Get.find();
  List data = [];
  List<OffersItemsModel> dataoffer = [];
  Map isFavorite = {};
  OffersData offersData = OffersData(Get.find());
  late StatusRequest statusRequest;

  Favoritedata favoriteData = Favoritedata(Get.find());
  setFavorite(id, val) {
    isFavorite[id] = val;
    update();
  }

  addFavorite(String itemsid) async {
    // data.clear();//
    // statusRequest = StatusRequest.loading;
    var response = await favoriteData.addfavorite(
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
          messageText: const Text("تم اضافة المنتج من المفضلة "),
        );
        // data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
  }

  removeFavorite(String itemsid) async {
    // data.clear();
    //  statusRequest = StatusRequest.loading;
    var response = await favoriteData.deletefavorite(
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
          messageText: const Text("تم حذف المنتج من المفضلة "),
        );
        // data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
  }
  //  key => id items
  //  Value => 1 OR 0

  String? cateid;

  @override
  void onInit() {
    search = TextEditingController();
    initData();
    getOffersData();
    super.onInit();
  }

  @override
  initData() {
    final args = Get.arguments;
    print("Get.arguments = $args");

    if (args != null) {
      categories = args["cat"] ?? [];
      selectedcat = args["selected"];
      cateid = args["catd"];
    } else {
      print(" لم يتم تمرير أي بيانات عبر Get.arguments");
    }
    // categories = Get.arguments['cat'];
    // selectedcat = Get.arguments['selected'];

    if (data.isEmpty) {
      getitems(cateid!);
    }

    // getitems(cateid!);//
  }

  @override
  changeCat(val, caid) {
    selectedcat = val;
    cateid = caid;
    getitems(cateid!);
    update();
  }

  @override
  getitems(cagtegoryid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await itemstdata.getData(cagtegoryid);
    print("=============================== Controller $response ");

    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  @override
  goToproductdetails(ItemsModel itemmodel) {
    Get.toNamed(AppRoute.details, arguments: {"itemsmodel": itemmodel});
  }

  getOffersData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await offersData.getData();
    print("=============================== Controller $response ");

    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        dataoffer.addAll(
          response['data'].map((e) => OffersItemsModel.fromJson(e)),
        );
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }
}
