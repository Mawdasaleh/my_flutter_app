class AppLink {
  static const String server = "http://localhost/backend";
  static const String test = "$server/test.php";
  static const String imageCategories =
      "http://192.168.8.97/backend/readfile.php?folder=categories&name=";

  static const String imageitems =
      "http://192.168.8.97/backend/readfile.php?folder=items&name=";

  //========================== Image ============================
  // static const String imagestCategories = "$imageststatic/categories";//

  // =============================================================
  //

  // ================================= Auth ========================== //

  static const String signUp = "$server/auth/signup.php";
  static const String login = "$server/auth/login.php";
  static const String verifycodessignup = "$server/auth/verifycode.php";
  static const String resend = "$server/auth/resend.php";
  // ================================= ForgetPassword ========================== //

  static const String checkEmail = "$server/forgetpassword/checkemail.php";
  static const String resetPassword =
      "$server/forgetpassword/ressetpassword.php";

  static const String verifycodeforgetpassword =
      "$server/forgetpassword/verifiycode.php";

  // Home

  static const String homepage = "$server/home.php";

  // items//
  static const String items = "$server/items/item.php";
  static const String itemssearch = "$server/items/search.php";
  // favorite
  static const String addfavorite = "$server/favorite/add.php";
  static const String removefavorite = "$server/favorite/remove.php";
  static const String viewfavorite = "$server/favorite/view.php";
  static const String deletefavorite = "$server/favorite/delete.php";

  //cart
  static const String addcart = "$server/cart/add.php";
  static const String removecart = "$server/cart/delete.php";
  static const String viewcart = "$server/cart/view.php";
  static const String getcontcartitems = "$server/cart/getcount.php";
  // address
  static const String addressView = "$server/address/view.php";
  static const String addressAdd = "$server/address/add.php";
  static const String addressEdit = "$server/address/edit.php";
  static const String addressDelete = "$server/address/delete.php";

  // Coupon

  static const String checkcoupon = "$server/coupon/checkcoupon.php";

  // Checkout
  static const String checkout = "$server/orders/checkout.php";

  // Orders
  static const String pendingorders = "$server/orders/pending.php";
  static const String ordersarchive = "$server/orders/archive.php";
  static const String ordersdetails = "$server/orders/details.php";
  static const String ordersdelete = "$server/orders/delete.php";

  //notification
  static const String notification = "$server/notification.php";
  //offers
  static const String offers = "$server/offer.php";
}
