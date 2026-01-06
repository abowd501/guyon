

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/CommentModel.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/containt/AppColors.dart';
import 'package:guyon/main.dart';
import 'package:http/http.dart' as http;

import '../Model/LikesModel.dart';


class CommentController extends GetxController{
  Rx<List<CommentModel>> comment=Rx<List<CommentModel>>([]) ;
  Rx<List<LikesModel>> ProductsById=Rx<List<LikesModel>>([]) ;
  final isLoading=false.obs;
  final isSorted=false.obs;
  final isCommentHdin=true.obs;
  final ProductsController _product=ProductsController();
  //late final box=prefs.get("token").obs;
  final String apiUrl = "$localhostip/api/comment";
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

  }

  Future getComment(int id) async{
    try{
      isLoading.value=true;
      comment.value.clear();
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse("$apiUrl/$id"),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        comment.value.clear();
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        print(jsonData.map((item) => comment.value.add( CommentModel.fromJson(item))));
      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future postComment(int id,String content) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.post(Uri.parse(apiUrl),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      },
      body: {
        'product_id': id.toString(),
        'content': content
      },
      );
      print(response.body);
      if (response.statusCode == 200) {
        isLoading.value=false;
         Get.snackbar("seccuss",
          'Added comment Seccussfully',
           colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
        getComment(id);
      } else {
        isLoading.value=false;
        Get.snackbar("error",
        jsonDecode(response.body),
        );
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      Get.snackbar("error1",
        e.toString(),
      );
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