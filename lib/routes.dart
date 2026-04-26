import 'package:flutter_application_1/bindings/itemsbinding.dart';
import 'package:flutter_application_1/bindings/mainbinding.dart';
import 'package:flutter_application_1/bindings/productdetails.dart';
import 'package:flutter_application_1/core/constant/routes.dart';

import 'package:flutter_application_1/core/middlewere/mymiddlwre.dart';
import 'package:flutter_application_1/view/address/add.dart';
import 'package:flutter_application_1/view/address/adddetails.dart';
import 'package:flutter_application_1/view/address/view.dart';
import 'package:flutter_application_1/view/screen/auth/forgetpassword/checkemail.dart';
import 'package:flutter_application_1/view/screen/auth/forgetpassword/successresset_password.dart';
import 'package:flutter_application_1/view/screen/auth/login.dart';
import 'package:flutter_application_1/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:flutter_application_1/view/screen/auth/signup.dart';
import 'package:flutter_application_1/view/screen/auth/forgetpassword/verifycode.dart';
import 'package:flutter_application_1/view/screen/auth/succcess_signup.dart';
import 'package:flutter_application_1/view/screen/auth/verifycodesignup.dart';
import 'package:flutter_application_1/view/screen/cart.dart';
import 'package:flutter_application_1/view/screen/checkout.dart';
import 'package:flutter_application_1/view/screen/favorite.dart';
import 'package:flutter_application_1/view/screen/homescreen.dart';
import 'package:flutter_application_1/view/screen/items.dart';
import 'package:flutter_application_1/view/screen/notification.dart';
import 'package:flutter_application_1/view/screen/offers.dart';
import 'package:flutter_application_1/view/screen/onboarding.dart';
import 'package:flutter_application_1/view/screen/orders/archive.dart';
import 'package:flutter_application_1/view/screen/orders/details.dart';
import 'package:flutter_application_1/view/screen/orders/pending.dart';
import 'package:flutter_application_1/view/screen/product_details.dart';
import 'package:get/get.dart';

List<GetPage<dynamic>>? routes = [
  //  Auth
  GetPage(name: AppRoute.login, page: () => Login()),
  GetPage(name: AppRoute.cartview, page: () => Cart()),
  // GetPage(name: AppRoute.test, page: () => TestView()),
  GetPage(
    name: "/",
    page: () => const Onboarding(),
    middlewares: [Mymddlere()],
  ),
  GetPage(name: AppRoute.signup, page: () => Signup()),
  GetPage(name: AppRoute.forgetPassword, page: () => Forgetpassword()),
  GetPage(name: AppRoute.verifyCode, page: () => Verifycode()),
  GetPage(name: AppRoute.resetPassword, page: () => Resetpassword()),
  GetPage(
    name: AppRoute.successResetPassword,
    page: () => SuccessResetPassword(),
  ),
  GetPage(name: AppRoute.successSignup, page: () => SuccessSignUp()),
  GetPage(name: AppRoute.verfiyCodeSignUp, page: () => VerfiyCodeSignUp()),

  GetPage(
    name: AppRoute.homescreen,
    page: () => HomeScreen(),
    binding: HomeScreenBinding(),
  ),
  GetPage(name: AppRoute.item, page: () => Items(), binding: ItemslBindings()),
  GetPage(
    name: AppRoute.details,
    page: () => ProductDetails(),
    binding: Product(),
  ),
  GetPage(name: AppRoute.fav, page: () => Favorite()),
  //address//
  GetPage(name: AppRoute.addressview, page: () => const AddressView()),
  GetPage(name: AppRoute.addressadd, page: () => AddressAdd()),
  GetPage(
    name: AppRoute.addressadddetails,
    page: () => const AddressAddDetails(),
  ),
  GetPage(name: AppRoute.checkout, page: () => const Checkout()),
  GetPage(name: AppRoute.orderspending, page: () => OrdersPending()),
  GetPage(name: AppRoute.ordersarchive, page: () => OrdersArchiveView()),
  GetPage(name: AppRoute.ordersdetails, page: () => const OrdersDetails()),
  GetPage(name: AppRoute.notification, page: () => const NotificationView()),
  GetPage(name: AppRoute.offers, page: () => const OffersScreen()),
];
