
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:guyon/Controllers/UserController.dart';
import 'package:guyon/containt/AppColors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/UsersModel.dart';
import '../Nav_bar.dart';
import 'SignUpScrean.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool passToggle = true;
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  UserController _userController=UserController();
  clear(){
    email.clear();
    password.clear();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Container(
          height:MediaQuery.of(context).size.height*1.0,
          decoration: BoxDecoration(
            image:DecorationImage(image: AssetImage("images/1.jpg"), fit: BoxFit.cover),
          ),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              textDirection: TextDirection.rtl,
             // mainAxisAlignment: MainAxisAlignment.end,
             // crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                //  SizedBox(height: 40,),
                // SafeArea(
                //   child: Container(
                //       //color: Color(0x6C858585),
                //       width: double.infinity,
                //       padding: EdgeInsets.all(10),
                //       child: Column(
                //         crossAxisAlignment: CrossAxisAlignment.end,
                //         children: [
                //           Text("مرحبا " ,style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight.bold),),
                //           Text("عزيزي الطالب انظم الينا " ,style: TextStyle(
                //             fontSize: 25,
                //             color: Colors.white,
                //             fontWeight: FontWeight.bold,
                //             decorationColor: Colors.black,
                //           ),),
                //           Text("للبحث عن مسكنك المناسب " ,style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight.bold),),
                //         ],
                //       )),
                // ),
                SizedBox(height: MediaQuery.of(context).size.height*0.2,),
                Container(
                  height: 80,
                  width: 80,
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(50),
                      image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),
                      boxShadow: [BoxShadow(
                          color: Theme.of(context).secondaryHeaderColor,
                          blurRadius: 3,
                          spreadRadius: 5
                      )]

                  ),
                  // child: Image.asset("images/2.jpg"),
                ),
                SizedBox(height: 10,),
                Center(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    // height: MediaQuery.of(context).size.height*0.5,
                    width:  MediaQuery.of(context).size.width*0.9,
                    decoration: BoxDecoration(
                        //borderRadius: BorderRadius.only(topLeft:Radius.circular(60),topRight: Radius.circular(60)),
                      borderRadius: BorderRadius.circular(60),
                        color:Theme.of(context).scaffoldBackgroundColor
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10,),
                        Text("تسجل الدخول",style:  TextStyle(
                            fontSize: 18,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold
                        ),),
                        SizedBox(height: 20),
                        SizedBox(height: 15,),
                        Container(
                          height: 70,
                          padding: EdgeInsets.all(12),
                          child: Container(
                            child: TextField(
                              controller: email,
                              keyboardType: TextInputType.emailAddress,
                              textDirection: TextDirection.rtl,
                              decoration: InputDecoration(
                                fillColor:Theme.of(context).scaffoldBackgroundColor,
                                filled: true,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), ),
                                label: Text("E-mail",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                                prefixIcon:Icon(Icons.email_sharp,color: Theme.of(context).primaryColor,size: 20,),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 70,
                          padding: EdgeInsets.all(12),
                          child: TextField(
                            controller:  password,
                            textDirection: TextDirection.rtl,
                            obscureText: passToggle,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color: Theme.of(context).primaryColor)),
                              filled: true,
                              fillColor: Theme.of(context).scaffoldBackgroundColor,
                              label: Text("كلمة السر    ",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor,),),
                              prefixIcon:Icon(Icons.lock,color: Theme.of(context).primaryColor,size: 20,),
                              suffixIcon: InkWell(
                                onTap: (){
                                  if(passToggle==true){
                                    passToggle=false;
                                  }else{
                                    passToggle=true;
                                  }
                                  setState((){});
                                },
                                child: passToggle? Icon(CupertinoIcons.eye_slash_fill,color: Theme.of(context).canvasColor,size: 18,):Icon(CupertinoIcons.eye_fill,color: Theme.of(context).canvasColor,size: 18,),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 25,),
                        Padding(
                          padding:  EdgeInsets.all(10),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width*0.5,
                            child: Material(
                              color: Theme.of(context).primaryColor,
                              borderRadius: BorderRadius.circular(30),
                              child: InkWell(
                                onTap: () async {

                                 await _userController.Login(email.text, password.text);
                                 if(_userController.isAuth.value){
                                   Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Nav_bar()));

                                 }

                                },
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 8,horizontal: 2),
                                    child:Obx(()=>_userController.isLoading.value? CircularProgressIndicator():Text("تسجل الدخول",style: TextStyle(
                                        color: Theme.of(context).scaffoldBackgroundColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold
                                    ),),),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          textDirection: TextDirection.rtl,
                          children: [
                            Text("ليس لديك حساب",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Theme.of(context).canvasColor,
                              ),
                            ),
                            TextButton(onPressed:(){

                              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>SignUp()));
                            },
                                child: Text("أنشاء حساب",
                                  style: TextStyle(
                                      fontSize: 12,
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
              ],
            ),
          )
      ),
    );
  }
}
