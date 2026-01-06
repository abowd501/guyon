import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:guyon/Nav_bar.dart';

import '../Controllers/Others.dart';
import '../containt/AppColors.dart';
import '../main.dart';
import 'IntridactionSlider.dart';
import 'LoginScreen.dart';
import 'SignUpScrean.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  darkcontroller _dark=darkcontroller();

  @override
  void initState() {
    Future.delayed(Duration(seconds: 5),() async {
      //String? token=await storsge.read(key: 'token');
      if(await storsge.read(key: 'token')!=null){
        print(await storsge.read(key: 'token'));
        print("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Nav_bar()));
      }else{
        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Login()));
      }

    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).secondaryHeaderColor,
      body: Container(
          height:MediaQuery.of(context).size.height*1.0,
          width:MediaQuery.of(context).size.width*1.0,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
           // image:DecorationImage(image: AssetImage("images/1.jpg"), fit: BoxFit.fill),
          ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 70,
                  margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width*0.38),
                  //padding: EdgeInsets.all( MediaQuery.of(context).size.width*0.05),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(20),
                    // boxShadow: [BoxShadow(
                    //   color: scontryColor,
                    //   blurRadius: 7,
                    //   spreadRadius: 5,
                    //   blurStyle: BlurStyle.outer
                    // )
                    //]
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 5,),
                      Icon(Icons.shopify,color: Theme.of(context).scaffoldBackgroundColor,size: 60,),
                    ],
                  ),
                ),
                Text("Youser",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Theme.of(context).primaryColor),),


              ],
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.height/2.53,
              left: MediaQuery.of(context).size.width*0.4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("سوق يسر",style: TextStyle(fontSize: 20,color: Theme.of(context).primaryColor),),
                  SizedBox(width: 5,),
                 // Icon(Icons.shopify,color: fourthColor,),
                ],
              ),
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.height/7,
              left: MediaQuery.of(context).size.width/2.2,
              child: CircularProgressIndicator(color: Theme.of(context).primaryColor,),
            ),
          ],
        ),

      ),
    );
  }
}
