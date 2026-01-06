import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:guyon/Controllers/Others.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import 'Screen/SplashScreen.dart';
final storsge=const FlutterSecureStorage();
darkcontroller _dark=darkcontroller();
String?   localhostip;


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  OneSignal.initialize("9d873047-714e-4d1f-89d6-44587077f004");
  OneSignal.Notifications.requestPermission(true);
  runApp(const Guyon());
  localhostip="https://youserapi-production-7a5f.up.railway.app";
}
class Guyon extends StatelessWidget {
  const Guyon({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
          //theme: ThemeData.dark(),
      textDirection: TextDirection.rtl,
      //themeMode: ThemeMode.dark,
      darkTheme:ThemeData.dark().copyWith(

        //primaryColor
        primaryColor: Color(0xFF46F8D2),
        iconTheme:IconThemeData(color: Color(0xFF46F8D2)) ,
        //secount Color
        secondaryHeaderColor: Color(0xFF022D4F),

        //third Color   text
        canvasColor: Color(0xFFFFFFFF),
        //fourthColor
        scaffoldBackgroundColor:Color(0xFF011627) ,
        //textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).apply(bodyColor: Colors.white),

      ) ,
     theme:ThemeData.light().copyWith(
       primaryColor: Color(0xFF004D40),
       //secount Color
       secondaryHeaderColor: Color(0xFFB2DFDB),

       //third Color
       canvasColor:  Color(0xFF000000),
       //fourthColor
       scaffoldBackgroundColor:Color(0xFFFFFFFF) ,
       //textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).apply(bodyColor: Colors.white),

     ) ,
          themeMode: ThemeMode.system,
          home:SplashScreen(),

      );


  }
}


