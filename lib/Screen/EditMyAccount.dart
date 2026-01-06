import 'dart:io';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:guyon/Controllers/UserController.dart';
import 'package:guyon/Model/UsersModel.dart';
import 'package:guyon/containt/AppColors.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../Nav_bar.dart';
import '../main.dart';
import 'LoginScreen.dart';


class EditMyAccountScreen extends StatefulWidget {
  const EditMyAccountScreen({super.key});

  @override
  State<EditMyAccountScreen> createState() => _SignUpState();
}

class _SignUpState extends State<EditMyAccountScreen> {
  bool passToggle = true;

  TextEditingController name=TextEditingController();
  TextEditingController storeName=TextEditingController();
  TextEditingController phone=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  UserController _userController=Get.put(UserController());
  ImagePicker imagePicker=ImagePicker();
  XFile? pickerImage;
  Future<void> pickerGallery()async{
    try{
      var image=await imagePicker.pickImage(source: ImageSource.gallery);
      if(image!=null){
        setState(() {
          pickerImage=image;
        });
      }
    }catch(error){
      print("good$error");
    }
  }
  final _formKey1=GlobalKey<FormState>();
  final Map<String,List<String>> dropCountry= {
  'اليمن':["حضرموت", "المهرة", "شبوة",],
    'أخرى':["أخرى"],
  };

  final Map<String,List<String>> dropGovernorate = {
    'حضرموت':["المكلا", "تريم", "سيئون", "الشحر", "القطن", "الديس الشرقية", "حورة", "السوم", "القف", "الغيل", "رماه", "العبر", "سحمة", "دوعن", "تاربة", "حريضة", "حوطة", "بئر أحمد", "القطن"],
    'المهرة':["الغيضة", "حوف", "شحن", "حصوين", "قشن", "المسيلة", "رصع", "عتاب", "فوة", "حاتم", "عُمان", "سيت", "ضبوت", "عُقبة", "ديفر", "قازع", "عكف", "ميفعة", "حلي"],
    'شبوة':["عتق", "حبان", "بيحان", "الروضة", "نصاب", "ميفعة", "عين", "حطيب", "جردان", "عسيلان", "عقبة", "عتق", "الصعيد", "جردان", "حبان", "الروضة", "حبان", "عتق", "نصاب"],
    'أخرى':["أخرى"],
};

  String? valueCountry = "اليمن";
  String? valueGovernorate = "حضرموت";
  String? valueCity ="المكلا";

  List<String> getStates(String country){
    return dropCountry[valueCountry]??[];
  }
  List<String> getCities(String state){
    return dropGovernorate[valueGovernorate]??[];
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    name.text=_userController.Users.value.first.name.toString();
    storeName.text=_userController.Users.value.first.storeName.toString();
    phone.text=_userController.Users.value.first.phone.toString();
    email.text=_userController.Users.value.first.email.toString();
  }
  @override



  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Form(
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            SingleChildScrollView(
              child: Column(
                textDirection: TextDirection.rtl,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height*0.11,),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20,horizontal: 50),
                    //height: MediaQuery.of(context).size.height*1.0,
                    //width:  MediaQuery.of(context).size.width*0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(0),
                        // borderRadius: BorderRadius.only(topLeft:Radius.circular(60),topRight: Radius.circular(60)),
                        color: Theme.of(context).scaffoldBackgroundColor
                    ),
                    child: Form(
                      key: _formKey1,
                      child: Column(
                        children: [
                          Container(
                              //top: 140,
                              //left: MediaQuery.of(context).size.width*0.37,
                              child:Container(
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                    color: Theme.of(context).primaryColor,
                                    borderRadius: BorderRadius.circular(100)
                                ),
                                child:Stack(
                                  children: [
                                    SizedBox(
                                      height: 100,
                                      width: 100,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(200),
                                        child: pickerImage!=null?Image.file(File(pickerImage!.path),fit: BoxFit.cover,):
                                        Image.network("$localhostip/${_userController.Users.value.first.image}",),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                          height: 30,
                                          width: 30,
                                          decoration: BoxDecoration(
                                              color: Theme.of(context).primaryColor,
                                              borderRadius: BorderRadius.circular(100)
                                          ),
                                          child: InkWell(child: Icon(Icons.play_for_work_outlined,color: Theme.of(context).scaffoldBackgroundColor,),
                                            onTap: () {
                                              pickerGallery();
                                            },)),
                                    ),
                                  ],

                                ),
                              )
                          ),
                          SizedBox(height: 20,),
                          Text("تعديل الحساب",style:  TextStyle(
                              fontSize: 22,
                              color: Theme.of(context).canvasColor,
                              fontWeight: FontWeight.bold
                          ),),
                           SizedBox(height: 20),
                          Container(
                            height: 50,
                            // padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Container(
                              child: TextFormField(
                                style: TextStyle(
                                  color: Theme.of(context).canvasColor
                                ),
                                controller: name,
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                validator: (val){
                                  if(val.toString().isNum || val!.isEmpty){
                                    return "الحقل فاضي او القيمة رقميه";
                                  }
                                },
                                keyboardType: TextInputType.emailAddress,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                                  fillColor:Theme.of(context).scaffoldBackgroundColor ,
                                  filled: true,
                                  border: OutlineInputBorder(gapPadding: 1,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.black, )),
                                  label: Text("اسم المستخدم",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),textDirection: TextDirection.rtl,),
                                  prefixIcon:Icon(Icons.account_circle_outlined,color: Theme.of(context).primaryColor,size: 25,),

                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Container(
                            height: 50,
                            child: Container(
                              child: TextFormField(
                                controller: storeName,
                                style: TextStyle(
                                    color: Theme.of(context).canvasColor
                                ),
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                validator: (val){
                                  if(val.toString().isNum || val!.isEmpty){
                                    return "الحقل فاضي او القيمة ليست رقميه";
                                  }
                                },
                                keyboardType: TextInputType.emailAddress,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                                  fillColor:Theme.of(context).scaffoldBackgroundColor ,
                                  filled: true,
                                  border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Theme.of(context).primaryColor, )),
                                  label: Text(" اسم المتجر",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                                  prefixIcon:Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Theme.of(context).scaffoldBackgroundColor
                                    ),
                                    child:Icon(Icons.confirmation_num_outlined,color: Theme.of(context).primaryColor,size: 25,),
                                  ),

                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Container(
                            height: 50,
                            child: Container(
                              child: TextFormField(
                                controller: phone,
                                style: TextStyle(
                                    color: Theme.of(context).canvasColor
                                ),
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                validator: (val){
                                  if(!val.toString().isNum || val!.isEmpty){
                                    return "الحقل فاضي او طول الرقم اقل من المطلوب ";
                                  }
                                },
                                keyboardType: TextInputType.emailAddress,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                                  fillColor:Theme.of(context).scaffoldBackgroundColor,
                                  filled: true,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Color(0xffbb8a52), )),
                                  label: Text("رقم الجوال",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                                  prefixIcon:Icon(Icons.phone,color: Theme.of(context).primaryColor,size: 20,),

                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Container(
                            height: 50,
                            child: Container(
                              child: TextFormField(
                                controller: email,
                                style: TextStyle(
                                    color: Theme.of(context).canvasColor
                                ),
                                cursorColor: Theme.of(context).primaryColor,
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                validator: (val){
                                  if(!val.toString().isEmail || val!.isEmpty){
                                    return " الحقل فاضي او القيمة غير صحيحه كايميل";
                                  }
                                },
                                keyboardType: TextInputType.emailAddress,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                                  fillColor:Theme.of(context).scaffoldBackgroundColor,
                                  filled: true,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Color(0xffbb8a52), )),
                                  label: Text("البريد الالكتروني",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                                  prefixIcon:Icon(Icons.email_outlined,color: Theme.of(context).primaryColor,size: 20,),

                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                        /*  Container(
                            height: 50,
                            child: TextFormField(
                              controller: password,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: (val){
                                if(val.toString().length<6 || val!.isEmpty){
                                  return "الحقل فاضي او القيمة اقل من 6";
                                }
                              },
                              textDirection: TextDirection.rtl,
                              obscureText: passToggle,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),),
                                filled: true,
                                fillColor: Theme.of(context).scaffoldBackgroundColor,
                                label: Text("كلمة السر    ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                                prefixIcon:Icon(Icons.lock_outline_rounded,color: Theme.of(context).primaryColor,size: 20,),
                                suffixIcon: InkWell(
                                  onTap: (){
                                    if(passToggle==true){
                                      passToggle=false;
                                    }else{
                                      passToggle=true;
                                    }
                                    setState((){});
                                  },
                                  child: passToggle? Icon(CupertinoIcons.eye_slash_fill,color: Theme.of(context).canvasColor,size: 18,):Icon(CupertinoIcons.eye_fill,size: 18,),
                                ),
                              ),
                            ),
                          ),
                          // SizedBox(height: 10,),
                          SizedBox(height: 15,),
                          Container(
                            height: 50,
                            child: TextFormField(
                              // controller: password,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: (val){
                                if(val!=password.text){
                                  return "الحقل فاضي او القيمة اقل من 6";
                                }
                              },
                              textDirection: TextDirection.rtl,
                              obscureText: passToggle,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),),
                                filled: true,
                                fillColor: Theme.of(context).scaffoldBackgroundColor,
                                label: Text(" تاكيد كلمة السر    ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).primaryColor,),),
                                prefixIcon:Icon(Icons.lock_outline_rounded,color: Theme.of(context).primaryColor,size: 20,),
                                suffixIcon: InkWell(
                                  onTap: (){
                                    if(passToggle==true){
                                      passToggle=false;
                                    }else{
                                      passToggle=true;
                                    }
                                    setState((){});
                                  },
                                  child: passToggle? Icon(CupertinoIcons.eye_slash_fill,color: Theme.of(context).canvasColor,size: 18,):Icon(CupertinoIcons.eye_fill,size: 18,),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),*/
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  SizedBox(height: 5,),
                                  Text('الدولة',style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,fontWeight: FontWeight.bold),),
                                  SizedBox(height: 5,),
                                  Container(
                                    width: MediaQuery.of(context).size.width*0.22,
                                    height: 35,
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).scaffoldBackgroundColor,
                                      borderRadius: BorderRadius.circular(20),
                                      /* boxShadow: [BoxShadow(
                                color: Theme.of(context).primaryColor,
                                blurRadius: 1,
                                spreadRadius: 0
                            )]*/
                                    ),
                                    child:  DropdownButton<String>(
                                        value: valueCountry,
                                        dropdownColor: Theme.of(context).secondaryHeaderColor,
                                        borderRadius: BorderRadius.circular(20),
                                        isExpanded: true,
                                        //menuMaxHeight: 350,
                                        elevation: 0,
                                        items: dropCountry.keys.map((e) =>
                                            DropdownMenuItem<String>(
                                                value: e,
                                                child: Center(child: Text(e,style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,fontWeight: FontWeight.normal),))))
                                            .toList(),
                                        onChanged: (val) {
                                          setState(() {
                                            valueCountry = val;
                                             valueGovernorate=null;
                                             valueCity=null;
                                          }
                                          );
                                        }
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  SizedBox(height: 5,),
                                  Text('المحافظة',style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,fontWeight: FontWeight.bold),),
                                  SizedBox(height: 5,),
                                  Container(
                                    width: MediaQuery.of(context).size.width*0.20,
                                    height: 35,
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).scaffoldBackgroundColor,
                                      borderRadius: BorderRadius.circular(20),
                                      /* boxShadow: [BoxShadow(
                                color: Theme.of(context).primaryColor,
                                blurRadius: 1,
                                spreadRadius: 0
                            )]*/
                                    ),
                                    child:  DropdownButton<String>(
                                        value: valueGovernorate,
                                        dropdownColor: Theme.of(context).secondaryHeaderColor,
                                        borderRadius: BorderRadius.circular(20),
                                        isExpanded: true,
                                        //menuMaxHeight: 350,
                                        elevation: 0,
                                        items:dropCountry!=null?getStates(valueCountry!).map((e) =>
                                            DropdownMenuItem<String>(
                                                value: e,
                                                child: Center(child: Text(e,style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,fontWeight: FontWeight.normal),))))
                                            .toList():[],
                                        onChanged: (val) {
                                          setState(() {
                                            valueGovernorate = val;
                                            valueCity=null;
                                          }
                                          );
                                        }
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  SizedBox(height: 5,),
                                  Text('المدينة',style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,fontWeight: FontWeight.bold),),
                                  SizedBox(height: 5,),
                                  Container(
                                    width: MediaQuery.of(context).size.width*0.20,
                                    height: 35,
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).scaffoldBackgroundColor,
                                      borderRadius: BorderRadius.circular(20),
                                      /* boxShadow: [BoxShadow(
                                color: Theme.of(context).primaryColor,
                                blurRadius: 1,
                                spreadRadius: 0
                            )]*/
                                    ),
                                    child:  DropdownButton<String>(
                                        value: valueCity,
                                        dropdownColor: Theme.of(context).secondaryHeaderColor,
                                        borderRadius: BorderRadius.circular(20),
                                        isExpanded: true,
                                        //menuMaxHeight: 350,
                                        elevation: 0,
                                        items:valueGovernorate!=null? getCities(valueGovernorate!).map((e) =>
                                            DropdownMenuItem<String>(
                                                value: e,
                                                child: Center(child: Text(e,style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,),))))
                                            .toList():[],
                                        onChanged: (val) {
                                          setState(() {
                                            valueCity = val;
                                          }
                                          );
                                        }
                                    ),
                                  ),
                                ],
                              ),

                            ],
                          ),
                          SizedBox(height: 25,),
                          // SizedBox(height: 15,),
                          Obx(() => _userController.isLoading.value?CircularProgressIndicator():Container(
                            height: 40,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width*0.5,
                              child: Material(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(30),
                                child: InkWell(
                                  onTap: () async{
                                    /* if(pickerImage.toString()=="null"){
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("  تاكد من اضافة صورة لحسابك")));

                                    }*/
                                    if(_formKey1.currentState!.validate()==true){
                                      UsersModel stud= UsersModel(
                                        id:1 ,
                                        name: name.text,
                                        storeName: storeName.text,
                                        phone: phone.text,
                                        email: email.text,
                                        password: password.text,
                                        image:pickerImage?.path ,
                                        country:valueCountry.toString(),
                                        governorate: valueGovernorate.toString(),
                                        city: valueCity.toString(),
                                        //image: "klkl",
                                      );
                                      await _userController.UpdateUserProfile(stud,pickerImage);
                                      if(_userController.isAuth.value==true){
                                        
                                       Navigator.pop(context);
                                        _userController.isAuth.value==false;
                                      }
                                    }
                                  },
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 0),
                                      child: Text(" تعديل الحساب",style: TextStyle(
                                          color: Theme.of(context).scaffoldBackgroundColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold
                                      ),),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),),
                         
                          SizedBox(height: MediaQuery.of(context).viewInsets.bottom,)
                        ],
                      ),
                    ),

                  ),
                  //SizedBox(height: 50,)
                ],
              ),
            ),
            Positioned(
              top: 40,
                child: InkWell(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back_rounded,color: Theme.of(context).canvasColor,),
                  ),


            ),
         

          ],
        ),
      ),
    );
  }
}

