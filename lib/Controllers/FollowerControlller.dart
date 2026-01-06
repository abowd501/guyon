

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/FollowersModel.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/Model/UsersModel.dart';
import 'package:guyon/main.dart';
import 'package:http/http.dart' as http;

import '../Model/LikesModel.dart';
import '../containt/AppColors.dart';




class FollowersController extends GetxService{
  RxList<UsersModel> followers=<UsersModel>[].obs ;
  RxList<UsersModel> following=<UsersModel>[].obs;
  Rx<List<LikesModel>> ProductsById=Rx<List<LikesModel>>([]) ;
  final isLoading=false.obs;
  final isFollowing=false.obs;
  final ProductsController _product=ProductsController();
 // late final box=prefs.get("token").obs;
  final String apiUrl = "$localhostip/api/follower";
  @override
  void onInit() {
    // TODO: implement onInit

    super.onInit();

  }


  Future getFollowers() async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse(apiUrl),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        print(jsonData.map((item) => followers.value.add( UsersModel.fromJson(item))));      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future getFollowing(int type) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse("$apiUrl/$type"),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        //likes.value.clear();
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        if(type==1){
          print(jsonData.map((item) => followers.value.add( UsersModel.fromJson(item))));
        }else if(type==2){
          print(jsonData.map((item) => following.value.add( UsersModel.fromJson(item))));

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

  Future followingAndDisFollowing(FollowersModel followersModel) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      final response = await http.post(Uri.parse(apiUrl),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      },body: followersModel.toJson());
      var data=jsonDecode(response.body);
     // print(data);
      if (response.statusCode == 200&&data["message"]=='following') {
        isLoading.value=false;
        //isFollowing.value=true;
        //print(data);
        Get.snackbar("seccuss",
            data["message"],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
      } else if(response.statusCode == 200&&data["message"]=='unfollowing'){
        isLoading.value=false;
        //isFollowing.value=false;
        //print(data);
        Get.snackbar("seccuss",
            data["message"],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
      }else {
        isLoading.value=false;
        Get.snackbar("fiald",
            data["message"],
            colorText: Colors.red,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined),
        );
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
      Get.snackbar("fiald",
        e.toString(),
        colorText: Colors.red,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined),
      );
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
        //followers.value[id].=false;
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