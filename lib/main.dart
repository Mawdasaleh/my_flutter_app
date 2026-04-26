import 'package:flutter/material.dart';
import 'package:flutter_application_1/bindings/initialbindng.dart';
import 'package:flutter_application_1/core/constant/apptheme.dart';
import 'package:flutter_application_1/core/localization/changelocal.dart';
import 'package:flutter_application_1/core/localization/translation.dart';
import 'package:flutter_application_1/core/services/myservises.dart';
import 'package:flutter_application_1/routes.dart';

import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce Course',
      locale: controller.language,
      theme: themeEnglish,
      initialBinding: InitialBindings(),
      getPages: routes,
      // home: Onboarding(),
    );
  }
}

//marwa.sale78@gmail.com
//memme@gmail.com//
// memm96 //
//flutter run
// 0 =>deliveriy ;1=>recieve

//0 =>cash ;1=>paymentcard
