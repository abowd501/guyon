
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:guyon/containt/AppColors.dart';

class AboutApp extends StatefulWidget {
  const AboutApp({super.key});

  @override
  State<AboutApp> createState() => _AboutApp();
}

class _AboutApp extends State<AboutApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(40),
              boxShadow: [BoxShadow(
                  color: Theme.of(context).secondaryHeaderColor,
                  blurRadius: 7,
                  spreadRadius: 1
              )]
          ),
        ),
        title: Text("عن تطبيق يسر",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Theme.of(context).primaryColor),),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          decoration: BoxDecoration(
            //    color: Color(0xec574c47),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),
                    decoration: BoxDecoration(
                      //color: Theme.of(context).scaffoldBackgroundColor,
                     // borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: double.infinity,
                          height:30,
                          decoration: BoxDecoration(
                             // color: Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Center(
                            child: Text(
                              " 🛍️ ما هو تطبيق يسر؟ ",
                              style: TextStyle(
                                  fontSize: 17,
                                  color: Theme.of(context).canvasColor,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),
                       SizedBox(height: 10,),
                        Text(''' يسر هو منصة إلكترونية تهدف إلى تسهيل التواصل التجاري بين الأفراد والشركات، وتتيح للمستخدمين عرض وطلب المنتجات والخدمات بطريقة مباشرة وسهلة.''',
                          style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).canvasColor
                          ),
                        ),
                       SizedBox(height: 10,),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),
                    decoration: BoxDecoration(
                      //color: Colors.transparent,
                     // borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(

                      children: [
                        Container(
                          width: double.infinity,
                          height:30,
                          decoration: BoxDecoration(
                             // color: fourthColor,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Center(
                            child: Text(
                              "⭐ أبرز مميزات تطبيق يسر:",
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Theme.of(context).canvasColor,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),

                        Text('''
إنشاء متجر إلكتروني خاص لعرض المنتجات والخدمات وأنواع متعددة من الإعلانات تشمل:

المنتجات الجديدة والمستعملة
العقارات
الوظائف
الدورات التعليمية
الإعلانات التجارية والخدمية

سهولة الاستخدام: يمكن تصفح التطبيق بدون تسجيل، مع إمكانية إنشاء حساب لإدارة الإعلانات والتواصل.
نظام فلترة متقدم للبحث حسب المدينة، نوع الإعلان، الفئة، وغيرها.
تواصل مباشر مع المعلنين عبر الاتصال أو واتساب أو التعليقات.
إشعارات فورية بكل جديد من المتاجر والفئات التي تتابعها.
تحديد مواقع المتاجر عبر خرائط Google.
                        ''',
                          style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).canvasColor
                          ),
                          textAlign: TextAlign.center,
                        ),
                       SizedBox(height: 10,),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),
                    decoration: BoxDecoration(
                      ///color: fourthColor,
                     // borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(

                      children: [
                        Container(
                          width: double.infinity,
                          height:30,
                          decoration: BoxDecoration(
                              //color: fourthColor,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Center(
                            child: Text(
                              "🎯 رؤية يسر:",
                              style: TextStyle(
                                  fontSize: 17,
                                  color: Theme.of(context).canvasColor,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Text('''إنشاء مجتمع رقمي يتيح للأفراد التفاعل وتبادل المعلومات والخدمات من أي مكان وفي أي وقت، مع التركيز على نشر الوعي بأهمية التعامل الرقمي في المجتمع.

هل ترغب أن أساعدك في مقارنة دلني مع تطبيقات أخرى؟ أو تبحث عن فكرة لتطبيق مشابه؟ أنا جاهز!
                        ''',
                          style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).canvasColor
                          ),
                          textAlign: TextAlign.center,
                        ),
                       SizedBox(height: 60,),
                      ],
                    ),
                  ),


                ],
              ),
            ),
          ),
        ),
      ) ,
      // width: double.infinity,

    );
  }
}
