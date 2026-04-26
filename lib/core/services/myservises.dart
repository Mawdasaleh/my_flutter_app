import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyServices extends GetxService {
  late SharedPreferences sharedPreferences;

  Future<void> init() async {
    // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,);
    sharedPreferences = await SharedPreferences.getInstance();
    //  ما في return  /
  }
}

initialServices() async {
  await Get.putAsync<MyServices>(() async {
    final service = MyServices();
    await service.init(); // هنا نستنى init() يخلص
    return service; //    نرجع الـ instance بعد ما يتهيأ
  });
}




//  late GetStorage box;

//   Future<MyServices> init() async {
//     box = GetStorage(); 👈 فقط، ما يحتاج init هنا
//     return this;
// }}

// Future<void> initialServices() async {
//   await GetStorage.init(); 👈 لازم هنا قبل Get.putAsync
//   await Get.putAsync<MyServices>(() async => await MyServices().init());

// }
























  
