

import 'dart:convert';

import 'package:get/get.dart';
import 'package:guyon/Model/GroupsModel.dart';
import 'package:http/http.dart' as http;

import '../main.dart';





class GroupController extends GetxService{
  Rx<List<GroupsModel>> groups=Rx<List<GroupsModel>>([]) ;
  RxList<String> groups2=RxList();

  final isLoading=false.obs;
  late final selectValue=' '.obs;
  late RxInt selectIndex=1.obs;
  final String apiUrl = "$localhostip/api/group";
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getGroups();
    //selectValue.value=groups.value.first.nameGroup.toString();

  }

  Future getGroups() async{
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
        print(data);
        final List<dynamic>  jsonData = data["data"];
        selectValue.value=jsonData[0]['name_group'];
        selectIndex.value=jsonData[0]['id'];
        print(jsonData.map((item) => groups.value.add( GroupsModel.fromJson(item))));
        print(jsonData.map((item) => groups2.value.add( item['name_group'].toString() )));
        print( jsonData.map((item) => item['name_group'].toString()));
      } else {
        isLoading.value=false;
        throw Exception('Failed to load data');
      }
      print(groups.value.first.nameGroup);
    }catch(e){
      isLoading.value=false;
      print(e.toString());
    }
  }



}