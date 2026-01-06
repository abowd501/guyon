
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:guyon/containt/AppColors.dart';

class AboutYouser extends StatefulWidget {
  const AboutYouser({super.key});

  @override
  State<AboutYouser> createState() => _AboutYouser();
}

class _AboutYouser extends State<AboutYouser> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        flexibleSpace:Container(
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
        title: Text("ماذا تكون يسر",style: TextStyle(fontSize: 18,color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10,),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),
                decoration:BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [BoxShadow(
                          color: Theme.of(context).secondaryHeaderColor,
                          blurRadius: 7,
                          spreadRadius: 1
                      )]
                  ),

                child: Column(

                  children: [
                    Container(
                      width: double.infinity,
                      height:30,
                      decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(
                        child: Text(
                          "🏢 نبذة عن الشركة:",
                          style: TextStyle(
                              fontSize: 17,
                              color: Theme.of(context).canvasColor,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Text('''
  تهدف إلى نشر الوعي بأهمية التفاعل الرقمي في المجتمع.
تسعى إلى تعزيز التواصل التجاري بين الأفراد والشركات بطريقة سهلة وآمنة.
تركز على إنشاء مجتمع رقمي يسمح بتبادل المعلومات والخدمات من أي مكان وفي أي وقت.
                      ''',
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
                margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [BoxShadow(
                          color: Theme.of(context).secondaryHeaderColor,
                          blurRadius: 7,
                          spreadRadius: 1
                      )]
                  ),

                child: Column(

                  children: [
                    Container(
                      width: double.infinity,
                      height:30,
                      decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(
                        child: Text(
                          "🌐 خدماتها تشمل:",
                          style: TextStyle(
                              fontSize: 17,
                              color: Theme.of(context).canvasColor,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Text('''
 تطوير تطبيقات ومنصات إلكترونية مثل "دلني".
تقديم حلول تسويقية رقمية.
دعم المتاجر الإلكترونية والمعلنين في الوصول إلى جمهورهم المستهدف.
إذا كنت مهتمًا بمعرفة المزيد عن خدمات الشركة أو كيف يمكن الاستفادة منها في مشروعك، أقدر أساعدك في استكشاف ذلك! هل ترغب في ذلك؟
                    ''',
                      style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).canvasColor
                      ),
                      textAlign: TextAlign.center,
                    ),
                   SizedBox(height: 0,),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),
                margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                decoration:BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [BoxShadow(
                          color: Theme.of(context).secondaryHeaderColor,
                          blurRadius: 7,
                          spreadRadius: 1
                      )]
                  ),

                child: Column(

                  children: [
                    Container(
                      width: double.infinity,
                      height:30,
                      decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(
                        child: Text(
                          "🌟 رؤية ورسالة الشركة:",
                          style: TextStyle(
                              fontSize: 17,
                              color: Theme.of(context).canvasColor,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Text('''الرؤية: نشر الوعي بأهمية التفاعل الرقمي في المجتمع، وتعزيز التواصل التجاري لتقديم خدمات أفضل.
الرسالة: إنشاء مجتمع رقمي يتيح للأفراد التفاعل وتبادل المعلومات والخدمات من أي مكان وفي أي وقت.''',
                      style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).canvasColor
                      ),
                      textAlign: TextAlign.center,
                    ),
                   SizedBox(height: 0,),
                  ],
                ),
              ),
              SizedBox(height: 30,)

            ],
          ),
        ),
      ) ,
      // width: double.infinity,

    );
  }
}
