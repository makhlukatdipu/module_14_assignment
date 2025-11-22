import 'dart:convert';

import 'package:api_project/crud/model/productModel.dart';
import 'package:api_project/crud/utils/Urls.dart';


import 'package:http/http.dart' as http;

class ProductController{

  List<Data> products = [];
  bool isLoading = true;

//fetch product
  Future fatchProducts() async {

    final respons = await http.get(Uri.parse(Urls.readProduct));

    if(respons.statusCode == 200){
      isLoading = false;
      final data = jsonDecode(respons.body);

      ProductModel model = ProductModel.fromJson(data);
      products = model.data ?? [];
    }
  }


  //create product
  Future<bool> createProduct(Data data) async {
    final response = await http.post(Uri.parse(Urls.createProduct),

      headers: {
      'Content-Type' : 'application/json'
      },

      body: jsonEncode(
        {
          "ProductName": data.productName,
          "ProductCode": DateTime.now().microsecondsSinceEpoch,
          "Img": data.img,
          "Qty": data.qty,
          "UnitPrice": data.unitPrice,
          "TotalPrice": data.totalPrice
        }
      ),
    );
    if(response.statusCode == 200){
      return true;
    }else{
      return false;
    }
  }

  //update product

  Future<bool> updateProduct(String id, Data data) async {
    final response = await http.post(Uri.parse(Urls.updateProduct(id)),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "ProductName": data.productName,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice
      }),
    );

    if(response.statusCode == 200){
      return true;
    }else{
      return false;
    }
  }


  //delete product
  Future<bool> deleteProduct(String productId) async {
    final response = await http.get(Uri.parse(Urls.deleteProduct(productId)));

    if(response.statusCode == 200){
      return true;
    }else{
      return false;
    }
  }
}

