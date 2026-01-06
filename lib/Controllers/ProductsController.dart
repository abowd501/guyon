

import 'dart:async';
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/main.dart';
import 'package:http/http.dart' as http;

import '../Model/ProductsModel.dart';
import '../containt/AppColors.dart';

class ProductsController extends GetxController{

ProductsController(){

}
  RxList<ProductsModel> Products=<ProductsModel>[].obs;
  RxList<ProductsModel> userProducts=<ProductsModel>[].obs;
  RxList<ProductsModel> searchProductlist=<ProductsModel>[].obs;
  Rx<List<ProductsModel>> ProductById=Rx<List<ProductsModel>>([]);
  var currentPage=1.obs;
  var searchcurrentPage=1.obs;
  var myAccountPage=1.obs;
  final isLoading=false.obs;
  final hasMoreData=false.obs;
  final hasMoreSreachData=false.obs;
  final isSorted=true.obs;
  late final RxInt catgreisIndex=0.obs;
  final String apiUrl = "$localhostip/api/product";
  @override
  void onInit() {
    // TODO: implement onInit
    //getProducts();
    super.onInit();
  }

  Future getProducts() async{
    try{
     // isLoading.value=true;
      hasMoreData.value=true;
      String? token=await storsge.read(key: 'token');
      print(token);
      final response = await http.get(Uri.parse('$apiUrl?page=${currentPage.value}'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        hasMoreData.value=false;
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
         if(jsonData.isEmpty){

         }else{
           print(jsonData.map((item) => Products.value.add( ProductsModel.fromJson(item) )));
           currentPage.value++;
           hasMoreData.value=false;

         }


      } else {
        isLoading.value=false;
        hasMoreData.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      hasMoreData.value=false;
      print(e.toString());
    }
  }

  Future getProductsById(int id) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      print(token);
      Products.value.clear();
      final response = await http.get(Uri.parse('https://youserapi-production.up.railway.app/api/product/4'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        print(jsonData.map((item) => Products.value.add( ProductsModel.fromJson(item))));
      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future searchProducts(String value) async{
    try{
      isLoading.value=true;
      hasMoreSreachData.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse('${apiUrl}/search?value=$value&page=${searchcurrentPage.value}'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        hasMoreSreachData.value=false;
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        if(jsonData.isEmpty){

        }else{
          print(jsonData.map((item) => searchProductlist.value.add( ProductsModel.fromJson(item))));
          searchcurrentPage.value++;
          hasMoreSreachData.value=false;

        }

      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }
  Future getUserProducts() async{
    try{
      isLoading.value=true;

      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse('${apiUrl}/getUserProduct?page=${myAccountPage.value}'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {

        userProducts.clear();
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        if(jsonData.isEmpty){

        }else{
          print(jsonData.map((item) => userProducts.value.add( ProductsModel.fromJson(item))));
          searchcurrentPage.value++;
          hasMoreData.value=false;

        }
        isLoading.value=false;

      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future postProducts(ProductsModel productsModel,pickerImage) async{
    try{
      isLoading.value=true;
      hasMoreData.value=true;
      String? token=await storsge.read(key: 'token');
      var response = http.MultipartRequest('POST', Uri.parse(apiUrl));
      for(final image in pickerImage){
        final mulmage=await http.MultipartFile.fromPath('image[]', image.path);
        response.files.add(mulmage);
      }
      response.headers.addAll({'Accept': 'application/json', 'Authorization':'Bearer ${token}'});
      response.fields.addAll(productsModel.toJson());
      var res = await response.send();
      final data = await res.stream.bytesToString();


      if (res.statusCode == 200) {
        isLoading.value=false;
        hasMoreData.value=false;
       // var data=jsonDecode(responseBody.body);
        //print(data);
        //final List<dynamic>  jsonData = data["data"];
        if(data.isEmpty){

        }else{
          print(jsonDecode(data)["message"]);
          Get.snackbar("seccuss",
              '${jsonDecode(data)["message"]}',
              colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
          );

        }


      } else {
        isLoading.value=false;
        hasMoreData.value=false;
        print(jsonDecode(data)["message"]);
        Get.snackbar("seccuss1",
            '${jsonDecode(data)["message"]}',
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      isLoading.value=false;
      hasMoreData.value=false;
      print(e.toString());
    }
  }

  Future updateProducts(ProductsModel productsModel) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.put(Uri.parse('${apiUrl}/${productsModel.id}'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      },body: productsModel.toJson());
      var data=jsonDecode(response.body);
      print(data);
      if (response.statusCode == 200) {

        print(data);
        Get.snackbar("seccuss",
            '${data['message']}',
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
        isLoading.value=false;
      }else {

        Get.snackbar("fiald",
          data["message"],
          colorText: Colors.red,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined),
        );
        isLoading.value=false;
      }
    }catch(e){

      print(e.toString());
      Get.snackbar("fiald",
        e.toString(),
        colorText: Colors.red,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined),
      );
      isLoading.value=false;
    }
  }


  void checkLiked(ProductsModel product){
    try{
      print(product.id);
      if(product.likes==true){
        product.likes==false;

        update((product) as List<Object>?);

        print(product.likes);

      }else{
        product.likes=true;
        Products.refresh();
        update();

        print(product.likes);


      }


      update();
    }catch(e){
      print(e);
    }

  }


}