
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:guyon/Screen/AboutApp.dart';
import 'package:guyon/Screen/AboutYouser.dart';
import 'package:guyon/Screen/LoginScreen.dart';
import 'package:guyon/Screen/Privacy.dart';
import 'package:guyon/Screen/SplashScreen.dart';
import 'package:guyon/containt/AppColors.dart';
import 'package:new_device_apps/device_apps.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'Controllers/Others.dart';
import 'Screen/EditMyAccount.dart';
import 'Screen/Myaccount.dart';
import 'main.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final darkcontroller _dark=darkcontroller();
  @override
  Widget build(BuildContext context) {
    return Material(
     color: Theme.of(context).scaffoldBackgroundColor,
     animationDuration: Duration(seconds: 3),
     child: Container(
       padding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
       child: SingleChildScrollView(
         child: Column(
           textDirection: TextDirection.ltr,
           mainAxisAlignment: MainAxisAlignment.start,
           children: [
             //SizedBox(height: 10,),
             SafeArea(child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 InkWell(
                     onTap: (){
                       Navigator.pop(context);
                     },
                     child: Icon(Icons.arrow_back)),
                 Container(
                   height: 30,
                   width: 90,
                   padding: EdgeInsets.all(20),
                   decoration: BoxDecoration(
                     color: Colors.black38,
                     borderRadius: BorderRadius.circular(10),
                     image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                   ),
                   // child: Image.asset("images/2.jpg"),
                 ),


               ],
             )),
             SizedBox(height: 30,),
             Container(
               // width: 100,
               padding: EdgeInsets.symmetric(horizontal: 40,vertical: 2),
               margin: EdgeInsets.all(10),

               child: Container(child: Text("الاعدادات",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color:Theme.of(context).canvasColor
               ),)) ,
             ),

             //SizedBox(height: 20,),
             InkWell(
               onTap: () async {
                 print(await _dark.isDarkMode);
                   await _dark.changeTheme( !_dark.isDarkMode.value);
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>SplashScreen()));

                 print('sdsadad');
                 print(await _dark.isDarkMode);
                },
               child: Container(
                 padding: EdgeInsets.symmetric(horizontal: 20,),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: Theme.of(context).scaffoldBackgroundColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color: Theme.of(context).primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child: ListTile(
                   leading:true? Icon(CupertinoIcons.moon_fill,size: 20,color: Theme.of(context).primaryColor,):
                   Icon(CupertinoIcons.sun_max_fill,size: 24,color: Theme.of(context).primaryColor,)
                  ,
                   title:true? Text(" الوضع المظلم",style: TextStyle(fontSize: 12,color: Theme.of(context).canvasColor),):
                   Text(" الوضع المشرق",style: TextStyle(fontSize: 12,color: Theme.of(context).canvasColor),)
                   ,
                   trailing: Icon(Icons.arrow_forward_ios,size: 17,color: Theme.of(context).canvasColor),
                 ),
               ),
             ),
             SizedBox(height: 10,),
            /*InkWell(
               onTap: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>MyaccountScreen()));
               },
               child: Container(
                 padding: EdgeInsets.symmetric(horizontal: 20,),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: fourthColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color: primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child: ListTile(
                   leading: Icon(CupertinoIcons.person_alt,size: 24,color:primaryColor,),
                   title: Text("  معلومات الحساب",style: TextStyle(fontSize: 14,color: thridColor),),
                   trailing: Icon(Icons.arrow_forward_ios,size: 20,color: thridColor),
                 ),
               ),
             ),*/
             InkWell(
               onTap: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>EditMyAccountScreen()));
                 /*showDialog(context: context,
                   builder: (BuildContext context) {
                     return AlertDialog(
                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                       actionsPadding: EdgeInsets.all(20),
                       backgroundColor: fourthColor,
                       actions: [
                         EditMyAccountScreen()
                       ],
                     );
                   },
                 );*/
               },
               child: Container(
                 padding: EdgeInsets.symmetric(horizontal: 20,),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: Theme.of(context).scaffoldBackgroundColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color: Theme.of(context).primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child: ListTile(
                   leading: Icon(CupertinoIcons.person_add_solid,size: 20,color:Theme.of(context).primaryColor,),
                   title: Text("تعديل معلومات المستخدم",style: TextStyle(fontSize: 12,color: Theme.of(context).canvasColor),),
                   trailing: Icon(Icons.arrow_forward_ios,size: 17,color: Theme.of(context).canvasColor),
                 ),
               ),
             ),
             SizedBox(height: 10,),
             InkWell(
               onTap: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>AboutYouser()));
               },
               child: Container(
                 // width: 100,
                 padding: EdgeInsets.symmetric(horizontal: 20,),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: Theme.of(context).scaffoldBackgroundColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color: Theme.of(context).primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child: ListTile(
                   leading: Icon(CupertinoIcons.question, size: 24,color: Theme.of(context).primaryColor,),
                   title: Text("ماذا تكون يسر؟",style: TextStyle(fontSize: 14,color: Theme.of(context).canvasColor),),
                   trailing: Icon(Icons.arrow_forward_ios,size: 20,color: Theme.of(context).primaryColor,),
                 ),
               ),
             ),
             SizedBox(height: 10,),
             InkWell(
               onTap: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>Privacy()));

               },
               child: Container(
                 // width: 100,
                 padding: EdgeInsets.symmetric(horizontal: 20,vertical:0),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: Theme.of(context).scaffoldBackgroundColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color: Theme.of(context).primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child:ListTile(
                   leading: Icon(Icons.receipt, size: 24,color: Theme.of(context).primaryColor,),
                   title: Text(" سياسة الخصوصية",style: TextStyle(fontSize: 14,color: Theme.of(context).canvasColor),),
                   trailing: Icon(Icons.arrow_forward_ios,size: 20,color: Theme.of(context).canvasColor),             ),
               ),
             ),
             SizedBox(height: 10,),
             InkWell(
               onTap: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>AboutApp()));
               },
               child: Container(
                 // width: 100,
                 padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: Theme.of(context).scaffoldBackgroundColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color: Theme.of(context).primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child: ListTile(
                   leading: Icon(Icons.info_outline, size: 24,color: Theme.of(context).primaryColor,),
                   title: Text("عن التطبيق",style: TextStyle(fontSize: 14,color: Theme.of(context).canvasColor),),
                   trailing: Icon(Icons.arrow_forward_ios,size: 20,color: Theme.of(context).canvasColor),
                 ),
               ),
             ),
             SizedBox(height: 10,),
             InkWell(
               onTap: (){
                 showDialog(context: context,
                   builder: (BuildContext context) {
                     return AlertDialog(
                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                       actionsPadding: EdgeInsets.all(20),
                       actionsAlignment: MainAxisAlignment.center,
                       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                       title: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Icon(CupertinoIcons.phone_fill_arrow_down_left,color: Theme.of(context).primaryColor,),
                           SizedBox(width: 5,),
                           Text("التواصل  معا التطبيق",style: TextStyle(fontSize: 14,color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),),
                         ],
                       ),
                       content: Text("غزيزي المستخدم أختار طريقة التواصل المناسبة لك",style: TextStyle(fontSize: 13,color: Theme.of(context).canvasColor),),
                       actions: [
                         InkWell(
                           onTap: ()async{
                             String url='whatsapp://send?phone=772240564';
                             if(await canLaunchUrlString(url)){
                               await launchUrlString(url);
                               // print(packageName);
                             }
                           },
                           child: Container(
                               width: 90,
                               padding: EdgeInsets.all(5),
                               decoration: BoxDecoration(
                                   color: Theme.of(context).primaryColor,
                                   borderRadius: BorderRadius.circular(50)
                               ),
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [

                                   Center(child: Text(" واتساب",style: TextStyle(fontSize: 16,color: Theme.of(context).scaffoldBackgroundColor),)),
                                   Icon(CupertinoIcons.phone_circle,color: Theme.of(context).scaffoldBackgroundColor,),
                                 ],
                               )),
                         ),
                         InkWell(
                           onTap: () async {
                             String url='tel:772240564';
                             if(await canLaunchUrlString(url)){
                             await launchUrlString(url);
                             // print(packageName);
                             }
                           },
                           child: Container(
                               width: 90,
                               padding: EdgeInsets.all(5),
                               decoration: BoxDecoration(
                                   color: Theme.of(context).primaryColor,
                                   borderRadius: BorderRadius.circular(50)
                               ),
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [

                                   Center(child: Text(" اتصال",style: TextStyle(fontSize: 16,color: Theme.of(context).scaffoldBackgroundColor),)),
                                   Icon(CupertinoIcons.phone,color: Theme.of(context).scaffoldBackgroundColor,),
                                 ],
                               )),
                         ),
                       ],
                     );
                   },
                 );
               },
               child: Container(
                 // width: 100,
                 padding: EdgeInsets.symmetric(horizontal: 20,vertical:0),
                 margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                 decoration: BoxDecoration(
                     color: Theme.of(context).scaffoldBackgroundColor,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [BoxShadow(
                         color:Theme.of(context).primaryColor,
                         blurRadius: 1,
                         spreadRadius: 0
                     )]
                 ),
                 child:ListTile(
                   leading: Icon(Icons.call_outlined, size: 24,color:Theme.of(context).primaryColor,),
                   title: Text(" تواصل معنا",style: TextStyle(fontSize: 14,color: Theme.of(context).canvasColor),),
                   trailing: Icon(Icons.arrow_forward_ios,size: 20,color: Theme.of(context).canvasColor),             ),
               ),
             ),



             SizedBox(height: 20,),
             InkWell(
               onTap: () async {
                // Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Login()));
                // await storsge.delete(key: 'token');
                 showDialog(context: context,
                   builder: (BuildContext context) {
                     return AlertDialog(
                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                       actionsPadding: EdgeInsets.all(20),
                       actionsAlignment: MainAxisAlignment.center,
                       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                       title: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Icon(CupertinoIcons.question_circle_fill,color: Theme.of(context).primaryColor,),
                           SizedBox(width: 5,),
                           Text("تسجيل الخروج",style: TextStyle(fontSize: 14,color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),),
                         ],
                       ),
                       content: Text("غزيزي المستخدم هل بالفعل تريد تسجيل الخروج",style: TextStyle(fontSize: 13,color: Theme.of(context).canvasColor),),
                       actions: [
                             InkWell(
                               onTap: ()async{
                                  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Login()));
                                  await storsge.delete(key: 'token');
                               },
                               child: Container(
                                   width: 90,
                                   padding: EdgeInsets.all(5),
                                   decoration: BoxDecoration(
                                       color: Theme.of(context).primaryColor,
                                       borderRadius: BorderRadius.circular(50)
                                   ),
                                   child: Center(child: Text(" تأكيد",style: TextStyle(fontSize: 14,color: Theme.of(context).scaffoldBackgroundColor),))),
                             ),
                             InkWell(
                               onTap: (){
                                 Navigator.pop(context);
                               },
                               child: Container(
                                   width: 90,
                                   padding: EdgeInsets.all(5),
                                   decoration: BoxDecoration(
                                       color: Theme.of(context).primaryColor,
                                       borderRadius: BorderRadius.circular(50)
                                   ),
                                   child: Center(child: Text(" ألغاء",style: TextStyle(fontSize: 14,color: Theme.of(context).scaffoldBackgroundColor),))),
                             ),
                       ],
                     );
                   },
                 );

               },
               child: Container(
                 width: 180,
                   padding: EdgeInsets.all(5),
                   decoration: BoxDecoration(
                     color: Theme.of(context).primaryColor,
                     borderRadius: BorderRadius.circular(50)
                   ),
                   child: Center(child: Text("تسجل الخروج",style: TextStyle(fontSize: 14,color: Theme.of(context).scaffoldBackgroundColor),))),
             ),
           //  SizedBox(height: 100,)


           ],
         ),
       ),
     ),
    );
  }
}
