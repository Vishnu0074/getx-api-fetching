import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:progetx/models/Modelpro.dart';
import '../models/Products.dart';

class Apiservice {
  final baseurl = 'https://dummyjson.com';

  Future<List<Products>?> fetchProducts() async {
    Uri url = Uri.parse("$baseurl/products");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var json = jsonDecode(response.body);
      var resp =Modelpro.fromJson(json);
      return resp.products;
    }
  }
}
