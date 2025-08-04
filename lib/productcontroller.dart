import 'package:get/get.dart';
import 'package:progetx/services/apiservice.dart';

import 'models/Products.dart';

class Productcontroller extends GetxController{
  var plist=<Products>[].obs;
  Future<void> fetch() async {
    var list=await Apiservice().fetchProducts();
    plist.assignAll(list as Iterable <Products>);
    update();
  }
}