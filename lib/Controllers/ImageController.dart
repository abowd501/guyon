

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Model/ImagesModel.dart';
import 'package:guyon/main.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../Model/ProductsModel.dart';
import '../containt/AppColors.dart';

class ImageController extends GetxController{


  Rx<List<ImagesModel>> imageProductId=Rx<List<ImagesModel>>([]);
  Rx<List<ProductsModel>> ProductById=Rx<List<ProductsModel>>([]);
  var currentPage=1.obs;
  final isLoading=false.obs;
  final isHasData=false.obs;
  final isSorted=false.obs;
  late final RxInt catgreisIndex=0.obs;
  final String apiUrl = "$localhostip/api/image";


  ImagePicker imagePicker=ImagePicker();
  List<XFile> pickerImage=<XFile>[].obs;
  Future<void> pickerGallery()async{
    try{
      var image=await imagePicker.pickMultiImage(imageQuality: 50);
      if(image.isNotEmpty){
        pickerImage.addAll(image);
        image;
        isHasData.value=true;
      }else{
        isHasData.value=false;
      }
      update();
    }catch(error){
      print("good$error");
    }
  }

  Future getImageById(int id) async{
    try{
      isLoading.value=true;
      imageProductId.value.clear();
      String? token=await storsge.read(key: 'token');
      final response = await http.get(Uri.parse('${apiUrl}/$id'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      if (response.statusCode == 200) {
        isLoading.value=false;
        var data=jsonDecode(response.body);
        //print(data);
        final List<dynamic>  jsonData = data["data"];
        print(jsonData.map((item) => imageProductId.value.add( ImagesModel.fromJson(item))));
      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }

  Future postImage(int productsModel,pickerImage) async{
    try{
      isLoading.value=true;
      String? token=await storsge.read(key: 'token');
      var response = http.MultipartRequest('POST', Uri.parse(apiUrl));
      for(final image in pickerImage){
        final mulmage=await http.MultipartFile.fromPath('image[]', image.path);
        response.files.add(mulmage);
      }
      response.headers.addAll({'Accept': 'application/json', 'Authorization':'Bearer ${token}'});
      response.fields['product_id']=productsModel.toString();
      var res = await response.send();
      final data = await res.stream.bytesToString();

      if (res.statusCode == 200) {

        isLoading.value=false;
       // hasMoreData.value=false;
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
        //hasMoreData.value=false;
        print(jsonDecode(data)["message"]);
        Get.snackbar("seccuss1",
            '${jsonDecode(data)["message"]}',
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      isLoading.value=false;
      //hasMoreData.value=false;
      print(e.toString());
    }
  }

  Future deleteImage(int id) async{
    try{
      isLoading.value=true;
      imageProductId.value.clear();
      String? token=await storsge.read(key: 'token');
      final response = await http.delete(Uri.parse('${apiUrl}/$id'),headers: {
        'Accept': 'application/json',
        'Authorization':'Bearer ${token}',
      });
      var data=jsonDecode(response.body);
      if (response.statusCode == 200) {

        isLoading.value=false;
        Get.snackbar("seccuss",
            '${data["message"]}',
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );

      } else {
        isLoading.value=false;
        //hasMoreData.value=false;
        //print(jsonDecode(data)["message"]);
        Get.snackbar("seccuss1",
            '${data["message"]}',
            colorText: primaryColor,duration: Duration(seconds: 5),backgroundColor: fourthColor,icon: Icon(Icons.mark_email_read_outlined)
        );
      }
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }



}