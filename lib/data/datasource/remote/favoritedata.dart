import 'package:flutter_application_1/core/class/crud.dart';
import 'package:flutter_application_1/linkapi.dart';

class Favoritedata {
  Crud crud;
  Favoritedata(this.crud);
  addfavorite(String id, String itemid) async {
    var response = await crud.postData(AppLink.addfavorite, {
      "usersid": id,
      "itemsid": itemid,
    });

    return response.fold((l) => l, (r) => r);
  }

  deletefavorite(String id, String itemid) async {
    var response = await crud.postData(AppLink.removefavorite, {
      "usersid": id,
      "itemsid": itemid,
    });


    return response.fold((l) => l, (r) => r);
  }
}
