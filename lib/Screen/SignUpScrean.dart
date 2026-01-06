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


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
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

 /* pos(StudentModel s)async{

    var url = Uri.parse('http://$localhostip/Api_Student_m/SignUp.php');
    var req = http.MultipartRequest('POST', url);
    req.files.add(await http.MultipartFile.fromPath('image2', pickerImage!.path));
    req.fields.addAll(s.toJson());
    var res = await req.send();

    if (res.statusCode == 200 ) {
      final resBody = await res.stream.bytesToString();
      var dd=await json.decode(resBody);
      await prefs.setString("Student_Id", "${dd["Student_Id"]}");
      await prefs.setString("Role_Id", "${dd["Role_Id"]}");
      await prefs.setString("Email", "${dd["Email"]}");
      return dd['message'];

    }

  }*/
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override



  Widget build(BuildContext context) {
    return Material(
      child: Form(
        child: Container(
            height:MediaQuery.of(context).size.height*1.3,
            decoration: BoxDecoration(
              image:DecorationImage(image: AssetImage("images/1.jpg"),
                  fit: BoxFit.cover),
            ),
            child: SingleChildScrollView(
              reverse: true,
              child: Stack(
                children: [
                  Column(
                    textDirection: TextDirection.rtl,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          //width:MediaQuery.of(context).size.height*0.8,

                //   padding: EdgeInsets.all(10),
                          margin: EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Center(child: SafeArea(child: Text("انشاء حساب" ,style: TextStyle(fontSize: 18,color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),)))),
                      SizedBox(height: MediaQuery.of(context).size.height*0.15,),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 20,horizontal: 15),
                        //height: MediaQuery.of(context).size.height*1.0,
                        width:  MediaQuery.of(context).size.width*0.9,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(60),
                           // borderRadius: BorderRadius.only(topLeft:Radius.circular(60),topRight: Radius.circular(60)),
                            color: Theme.of(context).scaffoldBackgroundColor
                        ),
                        child: Form(
                          key: _formKey1,
                          child: Column(
                            children: [
                              SizedBox(height: 10,),
                              Text("أنشاء حساب",style:  TextStyle(
                                  fontSize: 22,
                                  color: Theme.of(context).scaffoldBackgroundColor,
                                  fontWeight: FontWeight.bold
                              ),),
                             // SizedBox(height: 0),
                              Container(
                                height: 50,
                               // padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Container(
                                  child: TextFormField(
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
                                      border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.black, )),
                                      label: Text("اسم المستخدم",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),textDirection: TextDirection.rtl,),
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
                                      label: Text(" اسم المتجر",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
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
                                      label: Text("رقم الجوال",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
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
                                      label: Text("E-mail",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                                      prefixIcon:Icon(Icons.email_outlined,color: Theme.of(context).primaryColor,size: 20,),

                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 15,),
                              Container(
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
                                    label: Text(" تاكيد كلمة السر    ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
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
                              SizedBox(height: 15,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    children: [
                                      SizedBox(height: 5,),
                                      Text('الدولة',style: TextStyle(color: Theme.of(context).canvasColor),),
                                      SizedBox(height: 5,),
                                      Container(
                                        width: MediaQuery.of(context).size.width*0.25,
                                        height: 35,
                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).scaffoldBackgroundColor,
                                          borderRadius: BorderRadius.circular(20),
                                          /* boxShadow: [BoxShadow(
                                    color: primaryColor,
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
                                                    child: Center(child: Text(e))))
                                                .toList(),
                                            onChanged: (val) {
                                              setState(() {
                                                valueCountry = val.toString();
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
                                      Text('المحافظة',style: TextStyle(color: Theme.of(context).canvasColor),),
                                      SizedBox(height: 5,),
                                      Container(
                                        width: MediaQuery.of(context).size.width*0.25,
                                        height: 35,
                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).scaffoldBackgroundColor,
                                          borderRadius: BorderRadius.circular(20),
                                          /* boxShadow: [BoxShadow(
                                    color: primaryColor,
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
                                            items:valueCountry!=null? getStates(valueCountry!).map((e) =>
                                                DropdownMenuItem<String>(
                                                    value: e,
                                                    child: Center(child: Text(e))))
                                                .toList():[],
                                            onChanged: (val) {
                                              setState(() {
                                                valueGovernorate = val.toString();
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
                                      Text('المدينة',style: TextStyle(color: Theme.of(context).canvasColor),),
                                      SizedBox(height: 5,),
                                      Container(
                                        width: MediaQuery.of(context).size.width*0.25,
                                        height: 35,
                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).scaffoldBackgroundColor,
                                          borderRadius: BorderRadius.circular(20),
                                          /* boxShadow: [BoxShadow(
                                    color: primaryColor,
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
                                                    child: Center(child: Text(e))))
                                                .toList():[],
                                            onChanged: (val) {
                                              setState(() {
                                                valueCity = val.toString();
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
                                            country:valueCountry.toString(),
                                            governorate: valueGovernorate.toString(),
                                            city: valueCity.toString(),
                                            //image: "klkl",
                                          );
                                          await _userController.Register(stud);
                                          print(_userController.isAuth.value);
                                          if(_userController.isAuth.value==true){
                                            name.clear();
                                            storeName.clear();
                                            phone.clear();
                                            email.clear();
                                            password.clear();
                                            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Nav_bar()));
                                            _userController.isAuth.value==false;
                                          }
                                        }
                                      },
                                      child: Center(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(vertical: 8,horizontal: 0),
                                          child: Text(" أنشاء حساب",style: TextStyle(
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                textDirection: TextDirection.rtl,
                                children: [
                                  Text(" لديك حساب",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Theme.of(context).canvasColor,
                                    ),
                                  ),
                                  TextButton(onPressed:(){
                                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Login()));
                                  },
                                      child: Text("تسجيل الدخول",
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(context).primaryColor
                                        ),
                                      ))
                                ],
                              ),
                              SizedBox(height: MediaQuery.of(context).viewInsets.bottom,)
                            ],
                          ),
                        ),

                      ),
                      SizedBox(height: 50,)
                    ],
                  ),
                  Positioned(
                      top: 140,
                      left: MediaQuery.of(context).size.width*0.37,
                      child:Container(
                        padding: EdgeInsets.all(3),
                        decoration: BoxDecoration(
                            color: Theme.of(context).secondaryHeaderColor,
                            borderRadius: BorderRadius.circular(100)
                        ),
                        child:Stack(
                          children: [
                            SizedBox(
                              height: 100,
                              width: 100,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(200),
                                child: pickerImage!=null?Image.file(File(pickerImage!.path),fit: BoxFit.cover,):Icon(CupertinoIcons.person_alt,size: 130,color: Theme.of(context).primaryColor,),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).scaffoldBackgroundColor,
                                      borderRadius: BorderRadius.circular(100)
                                  ),
                                  child: IconButton(icon: Icon(Icons.play_for_work_outlined,),
                                    onPressed: () {
                                      //pickerGallery();
                                    },)),
                            ),
                          ],

                        ),
                      )
                  ),

                ],
              ),

            )
        ),
      ),
    );
  }
}
