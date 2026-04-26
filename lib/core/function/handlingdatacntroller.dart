import 'package:flutter_application_1/core/class/statusrequest.dart';

handlingData(response) {
  if (response is StatusRequest) {
    return response;
  } else {
    return StatusRequest.success;
  }
}
//(response) {
 // if (response is StatusRequest) {
 //   return response;
 // }
 // if (response == null) {
  //  return StatusRequest.serverfailure;
  //}

  //if (response['status'] == "success") {
 //   return StatusRequest.success;
 // } else {
   // return StatusRequest.failure;
  //}
//}
