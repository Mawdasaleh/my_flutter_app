//import 'dart:async';//

import 'package:flutter_application_1/core/class/statusrequest.dart';
import 'package:flutter_application_1/core/function/handlingdatacntroller.dart';
import 'package:flutter_application_1/data/datasource/remote/orders/details_data.dart';
import 'package:flutter_application_1/data/model/ordersdetailsmodel.dart';

import 'package:flutter_application_1/data/model/ordersmodel.dart';
import 'package:get/get.dart';

class OrdersDetailsController extends GetxController {
  OrdersDetailsData ordersDetailsData = OrdersDetailsData(Get.find());

  List<Ordersdetailsmodel> data = [];

  late StatusRequest statusRequest;

  late OrdersModel ordersModel;

  // Completer<GoogleMapController>? completercontroller;

  // List<Marker> markers = [];

  double? lat;
  double? long;

  //CameraPosition? cameraPosition;

  intialData() {
    // if (ordersModel.ordersType == "0") {
    //  cameraPosition = CameraPosition(
    // target: LatLng(
    //   double.parse(ordersModel.addressLat!),
    //   double.parse(ordersModel.addressLong!),
    // ),
    // zoom: 12.4746,
    // );
    // markers.add(
    //  Marker(
    //  markerId: MarkerId("1"),
    //position: LatLng(
    // double.parse(ordersModel.addressLat!),
    // double.parse(ordersModel.addressLong!),
    //),
    //  ),
    // );
    //}
  }

  @override
  void onInit() {
    ordersModel = Get.arguments['ordersmodel'];
    print("=============================== Controller $ordersModel");
    // intialData();
    getData();
    super.onInit();
  }

  getData() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await ordersDetailsData.getData(ordersModel.ordersId!);

    print("===============================  DetailsDataController $response ");
    print(response);
    print(ordersModel.ordersId);
    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['statuss'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => Ordersdetailsmodel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }
}
