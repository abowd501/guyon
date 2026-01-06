
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:guyon/Controllers/GroupController.dart';
import 'package:guyon/Controllers/ImageController.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/AdsModel.dart';
import 'package:guyon/Model/GroupsModel.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/main.dart';
import 'package:image_picker/image_picker.dart';

import 'package:url_launcher/url_launcher_string.dart';

import '../Controllers/Ads.dart';
import '../Controllers/Others.dart';
import '../containt/AppColors.dart';

class AdsScreen extends StatefulWidget {
  const AdsScreen({super.key});

  @override
  State<AdsScreen> createState() => _AdsScreenState();
}

class _AdsScreenState extends State<AdsScreen> {
  @override
  darkcontroller _dark=darkcontroller();

  AdsApiService apiads=AdsApiService();
  TextEditingController productname=TextEditingController();
  TextEditingController currency=TextEditingController();
  TextEditingController price=TextEditingController();
  TextEditingController group=TextEditingController();
  TextEditingController description=TextEditingController();
  ImageController _imageController=ImageController();
  ProductsController _productsController=ProductsController();
  GroupController _groupController=GroupController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  List<String> dropCerrunty = [
    "ريال يمني",
    "ريال سعودي",
  ];
  List<String> dropGroup = [
    "أجهزة وألكترونيات",
    "ملابس",
    "عقارات",
    "مركبات وسيارات",
    "أدوات ومعدات",
    "أدوات مكتبية",
    "تحف وهدايا",
    "وظائف ومهن",
    "دورات وتعليم",
    "مأكولات",
    "أخرى",
  ];

  String? valueCerrunty = "ريال يمني";
  String? valueGroup = "عقارات";
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _groupController.getGroups() ;
    //valueGroup=_groupController.groups2.value.first;

  }

  Widget build(BuildContext context) {
    return Container(
      color: true?Theme.of(context).scaffoldBackgroundColor:Colors.teal.withOpacity(0.04),
      //margin: EdgeInsets.symmetric(horizontal: 10),
      child: SingleChildScrollView(
        child: SafeArea(
          child: Form(
            key: _formkey,
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
              padding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
              decoration: BoxDecoration(

                  borderRadius: BorderRadius.circular(20),
                 /* boxShadow: [BoxShadow(
                      color: primaryColor,
                      blurRadius: 500,
                      spreadRadius: 0
                  )]*/
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  SizedBox(height: 20,),
                  Center(child: Text('أضافة أعلان',style: TextStyle(color: Theme.of(context).primaryColor,fontSize: 15,fontWeight: FontWeight.bold),)),
                  SizedBox(height: 20,),
                  Text('أسم الأعلان',style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 12),),
                  SizedBox(height: 5,),
                  Container(
                    width: MediaQuery.of(context).size.width*0.9,
                    height: 35,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(
                            color: Theme.of(context).primaryColor,
                            blurRadius: 1,
                            spreadRadius: 0
                        )]
                    ),
                    child: TextFormField(
                      controller: productname,
                      validator: (value) {
                        if (value!.isEmpty||value.toString().isNum) {
                          return " الحقل فاضي او القيمة رقمية";
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                      textDirection: TextDirection.rtl,
                      decoration: InputDecoration(
                        fillColor:Theme.of(context).canvasColor ,
                        // filled: true,
                        //hintText: 'Enter your Product Or ADS',
                        hintStyle: TextStyle(color: Theme.of(context).canvasColor,fontSize: 13),
                        border: InputBorder.none,
                        //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.red, )),
                        //label: Text("البريد الالكتروني",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white,),),

                      ),
                    ),
                  ),
                  SizedBox(height: 20,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          SizedBox(height: 5,),
                          Text('العملة',style: TextStyle(color: Theme.of(context).canvasColor),),
                          SizedBox(height: 5,),
                          Container(
                            width: MediaQuery.of(context).size.width*0.3,
                            height: 35,
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [BoxShadow(
                                    color: Theme.of(context).primaryColor,
                                    blurRadius: 1,
                                    spreadRadius: 0
                                )]
                            ),
                            child:  DropdownButton<String>(
                                dropdownColor: Theme.of(context).secondaryHeaderColor,
                                borderRadius: BorderRadius.circular(20),
                                value: valueCerrunty,

                                isExpanded: true,
                                //menuMaxHeight: 350,
                                elevation: 0,
                                items: dropCerrunty.map((e) =>
                                    DropdownMenuItem<String>(
                                        value: e,
                                        child: Center(child: Text(e))))
                                    .toList(),
                                onChanged: (val) {
                                  setState(() {
                                    valueCerrunty = val.toString();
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
                          Text('السعر',style: TextStyle(color: Theme.of(context).canvasColor),),
                          SizedBox(height: 5,),
                          Container(
                            width: MediaQuery.of(context).size.width*0.45,
                            height: 35,
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [BoxShadow(
                                    color: Theme.of(context).primaryColor,
                                    blurRadius: 1,
                                    spreadRadius: 0
                                )]
                            ),
                            child: TextFormField(
                              controller: price,
                              validator: (value) {
                                if (value!.isEmpty||!value.toString().isNum) {
                                  return " الحقل فاضي او القيمة غير رقمية";
                                }
                                return null;
                              },
                              keyboardType: TextInputType.emailAddress,
                              textDirection: TextDirection.rtl,
                              decoration: InputDecoration(
                                fillColor:Colors.brown ,
                                // filled: true,
                                //hintText: 'وصف الأعلان',
                                hintStyle: TextStyle(color: Theme.of(context).canvasColor,fontSize: 13),
                                //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.red, )),
                               // label: Text("E-mail",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white,),),

                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Text('فئة الأعلان',style: TextStyle(color: Theme.of(context).canvasColor),),
                  SizedBox(height: 5,),
                   Container(
                    width: MediaQuery.of(context).size.width*0.9,
                    height: 35,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(
                            color: Theme.of(context).primaryColor,
                            blurRadius: 1,
                            spreadRadius: 0
                        )]
                    ),
                    child:  DropdownButton<String>(
                        dropdownColor: Theme.of(context).secondaryHeaderColor,
                        borderRadius: BorderRadius.circular(50),
                        value:valueGroup,
                        isExpanded: true,
                        //menuMaxHeight: 350,
                        elevation: 1,
                        items:dropGroup.map((e) =>
                            DropdownMenuItem<String>(
                                value: e,
                                child: Center(child: Text(e))))
                            .toList(),
                        onChanged: (val) {
                          setState(() {
                            valueGroup = val.toString();
                          }
                          );
                        }
                    ),
                  ),
                  SizedBox(height: 20,),
                  Text('الوصف',style: TextStyle(color: Theme.of(context).canvasColor),),
                  SizedBox(height: 5,),
                  Container(
                    decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(
                            color: Theme.of(context).primaryColor,
                            blurRadius: 1,
                            spreadRadius: 0
                        )]
                    ),
                    child: TextFormField(
                      controller: description,
                      validator: (value) {
                        if (value!.isEmpty||value.toString().isNum) {
                          return " الحقل فاضي او القيمة رقمية";
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                      textDirection: TextDirection.rtl,
                      //minLines: 4,
                      maxLines:4,
                      decoration: InputDecoration(
                        fillColor:Theme.of(context).canvasColor ,
                        // filled: true,
                        hintText: 'وصف الأعلان',
                        hintStyle: TextStyle(color: Theme.of(context).canvasColor,fontSize: 13),
                        border: InputBorder.none
                        //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.all(Radius.circular(20)),borderSide: BorderSide(color: Colors.white)),
                        //label: Text("E-mail",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white,),),

                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('عرض الصور',style: TextStyle(color: Theme.of(context).canvasColor,fontSize: 15,fontWeight: FontWeight.bold),),

                      InkWell(
                        onTap: () async {
                          //_imageController.pickerImage.clear();
                          await _imageController.pickerGallery();
                          print(_imageController.pickerImage.first.path);
                        },
                        child: Container(
                            width: 120,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(50)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image,color: Theme.of(context).scaffoldBackgroundColor,),
                                Text(" أضافة الصور",style: TextStyle(fontSize: 12,color: Theme.of(context).scaffoldBackgroundColor),),
                              ],
                            )),
                      ),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Obx(() =>_imageController.pickerImage.isEmpty==true?Text('لم يتم اختيار صور', style: TextStyle(color: Theme.of(context).canvasColor),):
                  Container(
                    height: 120,
                    //color: scontryColor,
                    child: ListView.builder(
                      //reverse: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: _imageController.pickerImage.length,
                        //shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return  InkWell(
                            onTap: (){ },
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                //color: Colors.black12,

                              ),
                              child: Stack(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(bottom: 5),
                                    width: 100,
                                    height: 110,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image:DecorationImage(image: FileImage(File(_imageController.pickerImage[index].path)),fit: BoxFit.cover),
                                    ),
                                    child: SizedBox(height: 200,),
                                  ),
                                  Positioned(
                                    top: 2,
                                    right: 3,
                                    child: InkWell(
                                      onTap: () async {
                                        await _imageController.pickerImage.removeAt(index);
                                      },
                                      child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                                          decoration: BoxDecoration(
                                              color: Colors.red,
                                              borderRadius: BorderRadius.circular(50)
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(Icons.delete,color: _dark.fourthColor,size: 17,),
                                              // Text("delete",style: TextStyle(fontSize: 12,color: Colors.red),),
                                            ],
                                          )),
                                    ),
                                  ),
                                  // _servceIcons[index],
                                  /// Text("${servces[index]}",style: TextStyle(fontSize: 10,color: thridColor),)
                                ],
                              ),
                            ),
                          );
                        }
                    ),
                  ),
                  ),

                  SizedBox(height: 20,),



                  SizedBox(height: 20,),
                  Center(
                    child:Obx(()=>_productsController.isLoading.value?CircularProgressIndicator(): InkWell(
                      onTap: () async {
                        if (_formkey.currentState!.validate() &&_imageController.pickerImage.isNotEmpty) {
                          await _productsController.postProducts(
                              ProductsModel(id: 1,
                                group:valueGroup.toString()  ,
                                name: productname.text,
                                currency: valueCerrunty.toString(),
                                price: price.text,
                                description: description.text,
                                createdAt: DateTime.now(),
                                updatedAt: DateTime.now(),),
                              _imageController.pickerImage);
                          productname.clear();
                          price.clear();
                          description.clear();
                          _imageController.pickerImage.clear();
                        }
                      },
                      child: Container(
                          width: 180,
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor,
                              borderRadius: BorderRadius.circular(50)
                          ),
                          child: Center(child: Text(" حفظ",style: TextStyle(fontSize: 16,color: Theme.of(context).scaffoldBackgroundColor),))),
                    ),),
                  ),
                  SizedBox(height: 50,),
                  SizedBox(height: MediaQuery.of(context).viewInsets.bottom,),



                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}















class ads extends StatelessWidget {
  ads({super.key});
  AdsApiService apiAds= AdsApiService();


  @override
  Widget build(BuildContext context) {
    return  FutureBuilder<List<AdsModel>>(
      future: apiAds.fetchAds(),
      builder: (BuildContext context,snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasError) {
            // print(snapshot.error);
            return Center(
              child: Center(child: Text("لاتوجد بيانات",style: TextStyle(color: Theme.of(context).canvasColor),)),
            );
          }
          return CarouselSlider.builder(
            itemCount: snapshot.data!.length,
            itemBuilder:(context,index,realindex){
              return InkWell(
                  onTap: () async {
                    await launchUrlString("${snapshot.data?[index]}");
                    SystemChrome.latestStyle;
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      image:DecorationImage(image: NetworkImage("$localhostip/${snapshot.data![index].image}",),fit: BoxFit.cover),
                    ),
                      child: SizedBox()),
              );
            },
            options: CarouselOptions(
                disableCenter: true,
                animateToClosest: false,
                reverse: true,
                autoPlay: true,
                autoPlayCurve: Curves.fastLinearToSlowEaseIn,
                autoPlayAnimationDuration: const Duration(milliseconds: 5000),
                autoPlayInterval: const Duration(seconds: 5),
                enlargeCenterPage: true,
                aspectRatio: MediaQuery.of(context).size.width,
                viewportFraction: 1.0,
                onPageChanged: (index,reason){

                }
            ),
          );
        }
        return CircularProgressIndicator();
      },

    ) ;


  }
}
