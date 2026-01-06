

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Model/UsersModel.dart';
import 'package:guyon/main.dart';
import 'package:http/http.dart' as http;

import '../containt/AppColors.dart';

class UserController extends GetxController{

  Rx<List<UsersModel>> Users=Rx<List<UsersModel>>([]) ;
  final isLoading=false.obs;
  final RxInt profileIndex=0.obs;
   final isAuth=true.obs;
  final String apiUrl = "$localhostip/api/userinfo";
  @override


  Future getUser() async{
    try{
      isLoading.value=true;
      Users.value.clear();
      String? token=await storsge.read(key: 'token');
      print(token);
      final response = await http.get(Uri.parse(apiUrl),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {

        var data=jsonDecode(response.body);
        print(data);
        final  jsonData = data["data"];
        print("2222222222222222222222222222222222222222222222222222222222222222222222");
        print(await jsonData.map((item) => Users.value.add( UsersModel.fromJson(item))).toString());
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

  Future Login(String email,String password) async{
    try{
      isLoading.value=true;
      final response = await http.post(Uri.parse("$localhostip/api/login"),
          body: {
            'email': email,
            'password': password
      },headers: {
        'Accept': 'application/json',
       // 'Authorization':'Bearer ${box}',
      });
      var data=jsonDecode(response.body);
      if (response.statusCode == 200) {
        isAuth.value=true;
        isLoading.value=false;
        await storsge.write(key: 'token', value: data['token']);
        //await storsge.write(key: 'token', value: data['token']);
       // prefs.setString('token', data['token']);
        //box.value=data['token'];
       // isAuth.value=true;


        print(data);
        Get.snackbar("seccuss",
            data['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined,color: primaryColor,)
        );
      }else {
        print(data);

        isAuth.value=false;
        isLoading.value=false;
        Get.snackbar("fiald",
            data['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: Colors.red,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      isAuth.value=false;
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future Register(UsersModel usersModel) async{
    try{
      isLoading.value=true;
      final response = await http.post(Uri.parse("$localhostip/api/register"),
          body: usersModel.toJson(),headers: {
        'Accept': 'application/json',
       // 'Authorization':'Bearer ${box}',
      });
      var data=jsonDecode(response.body);
      if (response.statusCode == 200) {
        isAuth.value=true;
        isLoading.value=false;
        await storsge.write(key: 'token', value: data['token']);



        print(data);
        Get.snackbar("seccuss",
            data['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined,color: primaryColor,)
        );
      }else {
        isAuth.value=false;
        isLoading.value=false;
        Get.snackbar("fiald",
            data['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: Colors.red,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      //isAuth.value=false;
      isLoading.value=false;
      print(e.toString());
    }
  }

  /*Future UpdateUserProfile(UsersModel usersModel) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');

      final response = await http.post(Uri.parse("http://$localhostip/api/userupdate"),
          body: usersModel.toJson(),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      var data=jsonDecode(response.body);
      print(data);
      if (response.statusCode == 200) {
        isAuth.value=true;
        isLoading.value=false;
        //await storsge.write(key: 'token', value: data['token']);



        print(data);
        Get.snackbar("seccuss",
            data['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined,color: primaryColor,)
        );
      }else {
        isAuth.value=false;
        isLoading.value=false;
        Get.snackbar("fiald",
            data['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: Colors.red,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      //isAuth.value=false;
      isLoading.value=false;
      print(e.toString());
    }
  }*/
  Future UpdateUserProfile(UsersModel usersModel,pickerImage) async{
    try{
      isLoading.value=true;
      //hasMoreData.value=true;
      String? token=await storsge.read(key: 'token');
      var response = http.MultipartRequest('POST', Uri.parse("$localhostip/api/userupdate"));

      final mulmage=await http.MultipartFile.fromPath('image', pickerImage.path);
      response.files.add(mulmage);

      response.headers.addAll({'Accept': 'application/json', 'Authorization':'Bearer ${token}'});
      response.fields.addAll(usersModel.toJson());
      var res = await response.send();
      final data = await res.stream.bytesToString();


      if (res.statusCode == 200) {
        isAuth.value=true;
        isLoading.value=false;
        //await storsge.write(key: 'token', value: data['token']);



        print(data);
        Get.snackbar("seccuss",
            jsonDecode(data)['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined,color: primaryColor,)
        );
      }else {
        isAuth.value=false;
        isLoading.value=false;
        Get.snackbar("fiald",
            jsonDecode(data)['message'],
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: Colors.red,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      isLoading.value=false;
     // hasMoreData.value=false;
      print(e.toString());
    }
  }
}