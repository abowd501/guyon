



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
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/LikesModel.dart';
import '../containt/AppColors.dart';




class darkcontroller extends GetxService{


  final isDarkMode = false.obs;
  bool get _isDarkMode => isDarkMode.value;
  final mood=false.obs;


  @override
  void onInit() {
    // TODO: implement onReady
    super.onInit();
    loadTheme();
   // changeTheme(_isDarkMode.value);
    //darkMoodstrat();

  }
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool('isDarkMode') ?? false;
    print(isDarkMode.value);

  }

  // Save and change theme
  Future<void> changeTheme(bool isDark) async {
    isDarkMode.value = isDark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);
  }


  Future<bool> darkMood() async {
   if(mood.value){
    return  mood.value=false;
    await storsge.write(key: 'mood', value: 'false') as bool ;
   }else{
     return  mood.value=true;
     await storsge.write(key: 'mood', value: 'true') as bool ;
   }

  }
  Future<void> darkMoodstrat() async {
   if(await storsge.read(key: 'mood') == 'true'){
      mood.value=true ;
  }else{
     mood.value=false ;
   }
  }

// Custom color variables
    Color get primaryColor =>
    isDarkMode.value ?  Color(0xFF46F8D2) :
    Color(0xFF004D40);


    Color get secondaryColor =>
    isDarkMode.value ?  Color(0xFF022D4F) :
    Color(0xFFB2DFDB);

    Color get thirdColor =>
    isDarkMode.value ?  Color(0xFFFFFFFF) :
    Color(0xFF000000);

    Color get fourthColor =>
    isDarkMode.value ?  Color(0xFF011627) :
    Color(0xFFFFFFFF);




}