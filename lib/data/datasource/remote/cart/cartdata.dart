import 'package:flutter_application_1/core/class/crud.dart';
import 'package:flutter_application_1/linkapi.dart';

class Cartdata {
  Crud crud;
  Cartdata(this.crud);
  addCart(String id, String itemid) async {
    var response = await crud.postData(AppLink.addcart, {
      "usersid": id,
      "itemsid": itemid,
    });

    return response.fold((l) => l, (r) => r);
  }

  deleteCart(String id, String itemid) async {
    var response = await crud.postData(AppLink.removecart, {
      "usersid": id,
      "itemsid": itemid,
    });

    return response.fold((l) => l, (r) => r);
  }

  getCountCart(String usersid, String itemsid) async {
    var response = await crud.postData(AppLink.getcontcartitems, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  viewCart(String usersid) async {
    var response = await crud.postData(AppLink.viewcart, {"usersid": usersid});
    return response.fold((l) => l, (r) => r);
  }

  checkCoupon(String couponname) async {
    var response = await crud.postData(AppLink.checkcoupon, {
      "couponname": couponname,
    });
    return response.fold((l) => l, (r) => r);
  }
}
