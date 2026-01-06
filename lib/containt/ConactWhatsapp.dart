


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_device_apps/device_apps.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
void CheckWhatsapp(BuildContext context) async{
  List<Application>apps=await DeviceApps.getInstalledApplications(
    includeSystemApps: true,
    includeAppIcons: true
  );
  List<Application>whatsapp=apps.where((app) => app.packageName.contains('whatsapp')).toList();
  if(whatsapp.isEmpty){
    for(int i=0;i==apps.length-1;i++){
      print(apps[i].appName);
    }
    ShowNoWhatsApp(context);
    print("00000000000000000000000000000002111111111111");
  }else{
    ShowWhatsApp(context, whatsapp);
   // print(whatsapp);
  }
}

void ShowNoWhatsApp(BuildContext context){
  showDialog(context: context, builder: (BuildContext context){
    return AlertDialog(
      title: Text("no whatsapp"),
      content: Text("you should to install whatsapp"),
      actions: [
        TextButton(onPressed: (){
          Navigator.of(context).pop();
        }, child:Text("ok") ),

      ],
    );
  });
}
void ShowWhatsApp(BuildContext context,List<Application> apps){
  showDialog(context: context, builder: (BuildContext context){
    return AlertDialog(
      alignment: Alignment.bottomCenter,
      title: Text("chose whatsapp"),
      content: Column(
        children: apps.map((app){
            return ListTile(
              title: Text(app.appName),
            onTap: (){
                print(app);
              launchwhatsapp(app.appName);
              Navigator.of(context).pop();
              },
            ) ;
        }).toList(),
        //  apps.map((e) => ListTile(title: Text(e.appName), onTap: (){launchwhatsapp(e.packageName)},);).toList();
      ),
      actions: [
        TextButton(onPressed: (){
          Navigator.of(context).pop();
        }, child:Text("ok") ),

      ],
    );
  });
}

void launchwhatsapp(String packageName) async{
  String url='whatsapp://send?phone=772240568';
  if(await canLaunchUrlString(url)){
    await launchUrlString(url);
    print(packageName);
  }else{
    throw "5555555555555555555555555";
  }
}