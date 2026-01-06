
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:guyon/containt/AppColors.dart';

class Privacy extends StatefulWidget {
  const Privacy({super.key});

  @override
  State<Privacy> createState() => _AboutState();
}

class _AboutState extends State<Privacy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        flexibleSpace: Container(
          decoration:BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [BoxShadow(
                    color: Theme.of(context).secondaryHeaderColor,
                    blurRadius: 7,
                    spreadRadius: 1
                )]
            ),

        ),
        title: Text("سياسة وشروط الاستخدام ",style: TextStyle(fontSize: 15,color: Theme.of(context).primaryColor),),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          width: double.infinity,
          height:MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            image:DecorationImage(image: AssetImage("images/app/Bg-3.png"),
                fit: BoxFit.cover),
          ),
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
                        //color: fourthColor,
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
                                " مقدمة ",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Theme.of(context).canvasColor,
                          ),
                          ),
                          Text('''
مرحبًا بك في (سوق يُسر) قبل استخدامك لأي من خدماتنا أو التصفح عبر منصتنا، نرجو منك قراءة هذه الشروط بعناية. باستخدامك لموقع "سوق يُسر" أو أي من خدماتنا، فإنك توافق على الالتزام بهذه الشروط والأحكام. إذا كنت لا توافق على هذه الشروط، يرجى عدم استخدام الموقع.
إن اتفاقية سياسة الاستخدام والشروط والبنود وجميع السياسات التي تم نشرها على سوق يُسر وضعت لحماية وحفظ حقوق كل من (سوق يُسر( للتجارة والتسويق المحدودة والبرمجيات و المستخدم الذي يصل إلى الموقع أو المنصة بتسجيل او بدون تسجيل سواء كان عميل او بائع أو ناشر لمحتوى إعلاني على المنصة. تم إنشاء الاتفاقية بناء على نظام التعاملات الإلكترونية و تخضع البنود والشروط والأحكام والمنازعات القانونية للقوانين والتشريعات والأنظمة المعمول بها في كل دولة من دول العالم . لكونك مستخدم فإنك توافق على الالتزام بكل ما يرد بهذه الاتفاقية في حال استخدامك للموقع او في حال الوصول إليه أو في حالة التسجيل في الخدمة. و يحق لسوق يُسر التعديل  على هذه الاتفاقية في أي وقت .وتعتبر ملزمة لجميع الأطراف بعد.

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
                      decoration: BoxDecoration(
                       // color: fourthColor,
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
                                " 1. قبول الشروط ",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Theme.of(context).canvasColor,
                          ),
                          ),
                          Text('''بمجرد دخولك أو استخدامك لموقع سوق يسر، فإنك توافق على الالتزام بكافة شروط الاستخدام المقررة في هذه الوثيقة. تعتبر هذه الشروط اتفاقًا قانونيًا بينك وبين "سوق يسر". في حال لم توافق على هذه الشروط، يجب عليك الامتناع عن استخدام الموقع.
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
                        //color: fourthColor,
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
                                " 2.  الأهلية ",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Theme.of(context).canvasColor,
                          ),
                          ),
                          Text('''يجب أن تكون أكثر من 18 عامًا لاستخدام خدماتنا أو أن تتمتع بالأهلية القانونية وفقًا للقوانين المحلية لبلدك. لإنشاء حساب والمنصة غير مسؤله عن اي تعامل أقل من سن الثامنة عشر

يحق لـ "سوق يسر" تعليق أو إنهاء حساب المستخدم في حال اكتشاف عدم الأهلية.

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
                        //color: fourthColor,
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
                                " 3.  المشتريات ",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Theme.of(context).canvasColor,
                          ),
                          ),
                          Text('''يسمح للمستخدمين بشراء السلع للاستخدام الشخصي أو التجاري وبتسويق السلع اليدوية والفنية مع خيارات متنوعة  للمنتجات بأسعار منخفضة 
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
                        //color: fourthColor,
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
                                " 4.  المدفوعات  ",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Theme.of(context).canvasColor,
                          ),
                          ),
                          Text('''يتم الدفع من خلال البطاقات الأنتمائية pay pal  في بعض الدول أو غيرها من خيارات الدفع التي توفرها المنصة 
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
                        //color: fourthColor,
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
                                " 5.الشحن والأسترجاع  ",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Theme.of(context).canvasColor,
                          ),
                          ),
                          Text('''(سوق يُسر ) غير مسؤول تماماً عن أي عمليه بيع أو شراء أو تعامل مع شركات شحن أو مكاتب شحن داخل المنصة جرت بين طرفين ابداً المنصة مسؤولة فقط عن ماتقدمه في صفحتها الخاصة فقط وماهو موثق ومعتمد لديها من الباعه والموردين فقط في حالة كانت غير متوافقة مع الوصف أو تالفة  وكان فيها حق وسياسة  الأسترجاع بين الطرفين حسب الشروط بينهما أو الوعد بعملية الأستلام والتسليم بين الطرفين إذا كان فيه ( قانون لألتزام بالوعد المحدد بين الطرفين ) مع التزام المستخدمون بالحفاظ على نزاهة التعاملات ومنع التلاعب بالمنتجات 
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
                        //color: fourthColor,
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
                                " 6.الخصوصية  ",
                                style:TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                          child: Divider(
                            height: 10,
                            color: Colors.black,
                          ),
                          ),
                          Text(''' يتم جمع بيانات المستخدمين لتحسين الخدمة وتخصيص الإعلانات ولكن قد يتم مشاركة البيانات مع شركاء تجاريين لتحسين المخدمات والتسويق المستهدف في جوها العام يتم على حماية  بياناتهم عبر تشفيرها .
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
                        //color: fourthColor,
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
                                " 7.القيود والشروط  ",
                                style:TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                            child: Divider(
                              height: 10,
                              color: Theme.of(context).canvasColor,
                            ),
                          ),
                          Text('''
لكونك الطرف الثاني في هذه الأتفاقية والمستفيد من خدمات سوق يُسر فعليك بالألتزام بالتالي :
-عدم الإعلان أو تحميل محتوى أو عناصر غير لائقة للتصنيفات المتاحة في المنصة والمسموح بيعها 
-عدم استعمال خدماتنا إذا كانت غير مؤهل قانونياً لإتمام هذه الأتفاقية 
-عدم احتواء الإعلان على عبارات من شأنها أن تؤدي بصورة مباشرة أو غير مباشرة إلى تضليل وخداع المستهلك 
-عدم احتواء الأعلان على شعارات أو علامة تجارية لاتملك حق استعمالها 
-يمنع إضافة روابط توجيه إلى مواقع إلكترونية أخرى أو أضافة روابط مجموعات على الوتساب
-عدم انتحال سمة ( سوق يُسر ) أو ممثل لها أو موضف فيها أو صفة  توحي بأنك تابع لمنصة وسوق ( يُسر ) بطريفة تضر بمصالحنا التجارية 
-يحق (لسوق يُسر) رفض أي أعلان يوحي بالتضليل أوالأحتيال على عملاء وزوار المنصة ويحق لها رفض الإعلان دون الرجوع إلى المعلن 
-يحق ( لمنصة يُسر ) التعديل على هذه الأتفاقية في أي وقت دون الرجوع إلى مستخدمي المنصة والتعديل يعتبر ملزم لجميع الأطراف لذلك ننصح بمتابعة هذه الأتفاقية بشكل مستمر 
-يمنع بيع السلع المقلدة أو التي تنتهك حقوق الملكية الفكرية 
-عندما تقوم بشراء أو بيع أي منتج أو خدمة عبر ( سوق يُسر ) بأنك توافق على دفع المبالغ المطلوبة وفقاً للتسعير المحدد. يتم تنفيذ جميع المعاملات وفقاً للأنظمة المتبعة في ( سوق يُسر ) بما في ذلك سياسة الدفع والشحن الخاصة بالموقع حسب سياسة وشروط الأستخدام 
-جميع المحتويات الموجودة على موقع ( سوق يُسر ) بما في ذلك النصوص والصور والشعارات والرموز والعلامات التجارية هي ملك لسوق يُسر أو مرخصة له 
-يُمنع نسخ أو أعادة نشر أو توزيع أي من محتويات السوق والمنصة دون الحصول على إذن كتابياً مسبق من إدارة الموقع 
-عند تحميل أو نشر أي محتوى على ( سوق يُسر ) تمنحنا ترخيصاً غير حصري لاستخدام هذا المحتوى في الترويج لمنتجاتك أو خدماتك أو لمساعدتك في إجراء المعاملات عبر المنصة والسوق .
-استخدام المنصة على مسؤوليتك تقدم ( سوق يُسر ) خدماتها على أساس ( كما هي ) ( وحسب توفرها ) ونحن لانتحمل أي مسؤولية عن أي أضرار أوخسائر ناجمة عن استخدامك للموقع أو أي منتجات أو خدمات يتم الحصول عليها من خلاله 
- سوق ( يُسر ) غير مسؤولة عن أي مشاكل قد تنشأ نتجة لشراء أو بيع المنتجات عبر الموقع من طرف ثالث, أنت مسؤول عن التعامل مع البائعين أو المشترين الآخرين بشكل مباشر 
-قد تخضع هذه الشروط والسياسة والقوانين والعقوبات على الطرف الثاني لقوانين ودساتير البلد( الذي يُقدم فيه الشكوى ) وتطبق وفقاً لها 
-في حال نشواء أي نزاع بينك وبين ( سوق يُسر ) فقط وفقط فيما يتعلق بما تقدمه في صفحته الخاصة فقط وماهو موثوق ومعتمد لديها من الباعة والموردين فقط في حالة كانت غير متوافقة مع الوصف أو تالفة  وكان فيها حق وسياسة  الأسترجاع بين الطرفين حسب الشروط بينهما أو الوعد بعملية الأستلام والتسليم بين الطرفين إذا كان فيه ( قانون لألتزام بالوعد المحدد بين الطرفين ) مع التزام المستخدمون بالحفاظ على نزاهة التعاملات ومنع التلاعب بالمنتجات سيتم حل النزاع ودياً بين السوق والطرق الآخر وإذا لم يتم الأتفاق يحال للجهات المختصة في البلد من خلال محاكم البلد.  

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
                        //color: fourthColor,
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
                                " 8.شروط تسجيل العضوية والأعتماد في ( سوق يُسر )   ",
                                style:TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                            child: Divider(
                              height: 10,
                              color:Theme.of(context).canvasColor,
                            ),
                          ),
                          Text('''العضو هو كل عميل قام بإدخال بياناته الشخصية الكاملة وكل ماهو متطلب منه لإنشاء حساب على منصة ( وسوق يُسر ) وفق شروط محدده تم تحديدها من قبل إدارة المنصة والسوق ومن هذه الشروط :
1-أختيار أسم لائق ومناسب خلال عملية التسجيل وأن لايكون متعلق بأي ألفاظ غير مقبولة أوخادشة للحياء ولاتقبلها الشريعة والعادات 
2-يجيب أن تقوم بتحديث رقم جوالك المرتبط بالعظوية في حال تغيير رقم جوالك أو فقدانه 
3-إذا كان اسم عضويتك يحتوي على اسم تجاري أو علامة تجارية يجيب أن يكون المالك للعلامة التجارية أومخول باستخدام الأسم أو العلامة التجارية في حال تبين غير ذلك فإن إدارة المنصة والسوق غير مسؤولة عن أي مخالفات تفرضها الجهات المسؤولة سواء داخل الدولة أو خارجها 
4-يمنع بيع العضوية أوالتنازل عنها لطرف آخر أو السماح لأي طرف آخر باستخدامها ويعتبر صاحب العضوية الأول هو المسؤول عنها تجاه أي مخالفات أو مسؤوليات قانونية 
5-بتسجيلك للعضوية في منصة ( وسوق يُسر ) فإنك تقر بأن للمنصة والسوق الأحقية في إيقاف رقمك أو حسابك أو أدراجه ضمن قائمة الحسابات الموقوفه في حال تم رفع بلاغ أو شكوى ضدك أوحال ارتكابك مخالفة ترى إدارة منصة ( سوق يُسر ) أنها تستحق الإيقاف, وكما تتعهد بعدم نشر هذه الوقائع والأحداث عبر المنصات الإكترونيه أو موقع التواصل الأجتماعي وغيرها, كما أن لها حق التوجيه للجهة المختصة بتوقيع العقوبات والغرامات وإلزامك بالتعويض عن جميع الأضرار والخسائر المترتبه جراء ذلك حسب اللوائح والدساتير لكل دولة 
6-إن عدم إلتزامك بتلك الشروط يمنح ( سوق يُسر ) للتجارة والتسويق المحدودة الحق كاملاً بحجب إعلانك ومن الوصول للموقع دون الحاجة لإبلاغك بذلك وأنت هنا تتعهد بعدم العودة لاستخدام الموقع والمنصة إلا بعد موافقة إدارة المنصة والسوق على ذلك 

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
                        // borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(

                        children: [
                          Container(
                            width: double.infinity,
                            height:30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Center(
                              child: Text(
                                " 9.العقوبات  ",
                                style:TextStyle(
                                    fontSize: 17,
                                    color: Theme.of(context).canvasColor,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                          Padding(padding: EdgeInsets.all(5),
                            child: Divider(
                              height: 10,
                              color: Theme.of(context).canvasColor,
                            ),
                          ),
                          Text('''تفرض المنصة والسوق عقوبات صارمة ضد جميع السلع المزورة أوالمخالفة أوأي أنتهاك لسياسة وشروط الأستخدام للمنصة والسوق كما يتعين على المستخدم تقديم معلومات دقيقة ويتجنب أي عمليات أحتيال وتلاعب للنظام وسياسة وشروط الأستخدام أو أي حقوق تتعلق بطرف ثالث
-عدم الأختراق أو التحايل على القوانين والأنظمة 
-إن عدم التزامك بتلك الشروط والسياسة يعطي للمنصة والسوق الحق في إلغاء عضويتك وتحويل مخالفتك للجهات المختصة بتوقيع العقوبات عند الحاجة ومنعك من الوصول للمنصة والسوق دون أدنى مسؤولية ودون الحاجة لإبلاغك بذلك ولايحق لك الأعتراض وأنت هنا تتعهد بعدم العودة لاستخدام المنصة إلأ بعد موافقة المنصة والسوق على ذلك  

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


                  ],
                ),
              ),
            ),
          ),
        ),
      ) ,
      // width: double.infinity,

    );
  }
}
