


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:guyon/Screen/LoginScreen.dart';
import 'package:guyon/containt/AppColors.dart';
import 'package:introduction_slider/introduction_slider.dart';

import 'Privacy.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionSlider(
      items: [
      IntroductionSliderItem(
        logo: Image.asset('images/intr_1.jpg'),
        title: Text("مرحبًا بك في يسر",style: TextStyle(fontWeight: FontWeight.bold),),
        subtitle: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("يسر هو منصة تسوق إلكترونية تتيح لك شراء وبيع المنتجات بسهولة وأمان بحيث نقوم بتوفير بيئة تفاعلية للمستخدمين من حيث السماح لك بعرض منتجاتك في منتصتنا او الشراء عن طريق التواصل المباشر معا مالك المنتج",textAlign: TextAlign.center,),
              SizedBox(height: 100,)
            ],
          ),
        )
        //backgroundColor: primaryColor,
      ),
      IntroductionSliderItem(
        logo: Image.asset("images/intr_11.jpg"),
        title: Text("  كيفية الاستخدام",style: TextStyle(fontWeight: FontWeight.bold),),
        subtitle: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("ابحث عن المنتجات التي تهمك باستخدام شريط البحث -",textAlign: TextAlign.right,),
              Text("تصفح الفئات المختلفة لتجد ما تبحث عنه -",textAlign: TextAlign.right,),
              Text("اضغط على أي منتج لمعرفة التفاصيل، والتواصل مع البائع -",textAlign: TextAlign.right,),
              SizedBox(height: 100,)
            ],
          ),
        )
        //backgroundColor: primaryColor,
      ),
      IntroductionSliderItem(
        logo: Image.asset("images/intr_10.gif"),
        title: Text(" ميزات التطبيق",style: TextStyle(fontWeight: FontWeight.bold),),
        subtitle: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(" ابحث عن المنتجات بسهولة باستخدام الفلاتر -",textAlign: TextAlign.right,),
              Text("قم بإضافة إعلاناتك الخاصة في دقائق -",textAlign: TextAlign.right,),
              Text("تواصل مباشرة مع البائعين للاستفسار عن المنتجات -",textAlign: TextAlign.right,),
              SizedBox(height: 100,)
            ],
          ),
        )
        //backgroundColor: primaryColor,
      ),
      IntroductionSliderItem(
        logo: Image.asset("images/intr_9.gif"),
        title: Text(" الشروط والاحكام",style: TextStyle(fontWeight: FontWeight.bold),),
        subtitle: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(" قم بقراءة الشروط والاحكام لمنصة يسر قبل الاستمرار -",textAlign: TextAlign.right,),
              Text("باستمرارك فأنك توافق على الشروط والاحكام  -",textAlign: TextAlign.right,),
              TextButton(
                  onPressed: (){ Navigator.push(context,MaterialPageRoute(builder: (context)=>Privacy()));},
                  child: Text('الشروط والاحكام',style: TextStyle(fontSize: 12),)),
              //Text("تواصل مباشرة مع البائعين للاستفسار عن المنتجات -",textAlign: TextAlign.right,),
              SizedBox(height: 80,)
            ],
          ),
        )
        //backgroundColor: primaryColor,
      ),


    ],
      done: Done(
      child: Icon(Icons.done),
        home: Login()
    ),
      next: Next(child: Icon(Icons.arrow_forward)),
      back: Back(child: Icon(Icons.arrow_back)),
      dotIndicator: DotIndicator(),
    );
  }
}
