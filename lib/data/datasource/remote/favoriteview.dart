import 'package:flutter_application_1/core/class/crud.dart';
import 'package:flutter_application_1/linkapi.dart';

class MyfavoriteData {
  Crud crud;
  MyfavoriteData(this.crud);
  getData(String id) async {
    var response = await crud.postData(AppLink.viewfavorite, {"id": id});

    return response.fold((l) => l, (r) => r);
  }

  deleteData(String id) async {
    var response = await crud.postData(AppLink.deletefavorite, {"id": id});

    return response.fold((l) => l, (r) => r);
  }
}
