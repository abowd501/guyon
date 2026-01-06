

import 'dart:convert';

import 'package:get/get.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/main.dart';
import 'package:http/http.dart' as http;

import '../Model/LikesModel.dart';


class LikesController extends GetxController{
  Rx<List<ProductsModel>> likes=Rx<List<ProductsModel>>([]) ;
  Rx<List<LikesModel>> ProductsById=Rx<List<LikesModel>>([]) ;
  final isLoading=false.obs;
  final isSorted=false.obs;
  final String apiUrl = "$localhostip/api/likes";
  @override
  void onInit() {
    // TODO: implement onInit
    getLikes().obs;
    super.onInit();

  }


  Future getLikes() async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse(apiUrl),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        likes.value.clear();
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        print(jsonData.map((item) => likes.value.add( ProductsModel.fromJson(item))));
      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }



  Future likeAndDisLike(ProductsModel id) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse('$apiUrl/${id.id}'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      var data=jsonDecode(response.body);
      if (response.statusCode == 200&&data['liked']) {
        isLoading.value=false;
       // _product.Products.value.firstWhere((element) => element.id==id).likes=true;
      // var ss= _product.Products.value.where((element) => element.id==id).first.likes=true;
        //update();
        // print(_product.Products.value.firstWhere((element) => element.id==id).id);
      } else if(response.statusCode == 200&&data['disliked']){
        isLoading.value=false;
        //_product.Products.value.where((element) => element.id==id).first.likes=false;
        //update(_product.Products.value );
       // print(_product.Products.value.where((element) => element.id==id));
      }else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future deleteLikes(int id) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.delete(Uri.parse('$apiUrl/$id'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        likes.value[id].likes=false;
        var data=jsonDecode(response.body);
         print(data);
      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }
}