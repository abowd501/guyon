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
import 'package:guyon/Model/ImagesModel.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/main.dart';
import 'package:image_picker/image_picker.dart';

import 'package:url_launcher/url_launcher_string.dart';

import '../Controllers/Ads.dart';
import '../containt/AppColors.dart';

class EditeProductScreen extends StatefulWidget {
  ProductsModel product;
   EditeProductScreen(this.product,  { super.key});

  @override
  State<EditeProductScreen> createState() => _AdsScreenState(product);
}

class _AdsScreenState extends State<EditeProductScreen> {
  @override
  ProductsModel product;
  AdsApiService apiads=AdsApiService();
  TextEditingController productname=TextEditingController();
  TextEditingController price=TextEditingController();
  //TextEditingController group=TextEditingController();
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

  String? valueCerrunty = "ريال سعودي";
  String? valueGroup= "عقارات" ;

  _AdsScreenState(this.product);
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _groupController.getGroups() ;
    _imageController.getImageById(product.id);
    productname.text=product.name;
    price.text=product.price;
    valueGroup=product.group.toString();
    valueCerrunty=product.currency.toString();
    description.text=product.description;
  }

  Widget build(BuildContext context) {
    return Material(
      child: Container(
        //margin: EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Form(
              key: _formkey,
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
                padding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                decoration: BoxDecoration(
                    color: fourthColor,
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
                    Center(child: Text('تعديل الاعلان',style: TextStyle(color: primaryColor,fontSize: 16,fontWeight: FontWeight.bold),)),
                    SizedBox(height: 20,),
                    Text('أسم المنتج',style: TextStyle(color: thridColor,fontSize: 12),),
                    SizedBox(height: 5,),
                    Container(
                      width: MediaQuery.of(context).size.width*0.9,
                      height: 35,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          color: fourthColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                              color: primaryColor,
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
                          fillColor:Colors.brown ,
                          // filled: true,
                          hintText: 'أدخل اسم المنتج',
                          hintStyle: TextStyle(color: thridColor,fontSize: 13),
                          //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.red, )),
                          //label: Text("البريد الالكتروني",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: thridColor,),),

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
                            Text('العملة',style: TextStyle(color: thridColor),),
                            SizedBox(height: 5,),
                            Container(
                              width: MediaQuery.of(context).size.width*0.3,
                              height: 35,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: fourthColor,
                                borderRadius: BorderRadius.circular(20),
                                /* boxShadow: [BoxShadow(
                                      color: primaryColor,
                                      blurRadius: 1,
                                      spreadRadius: 0
                                  )]*/
                              ),
                              child:  DropdownButton<String>(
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
                            Text('السعر',style: TextStyle(color: thridColor),),
                            SizedBox(height: 5,),
                            Container(
                              width: MediaQuery.of(context).size.width*0.45,
                              height: 35,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                  color: fourthColor,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [BoxShadow(
                                      color: primaryColor,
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
                                  hintText: 'Enter your Product Or ADS',
                                  hintStyle: TextStyle(color: thridColor,fontSize: 13),
                                  //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.red, )),
                                  label: Text("E-mail",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white,),),

                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Text('الصنف',style: TextStyle(color: thridColor),),
                    SizedBox(height: 5,),
                    Container(
                      width: MediaQuery.of(context).size.width*0.9,
                      height: 35,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          color: fourthColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                              color: primaryColor,
                              blurRadius: 1,
                              spreadRadius: 0
                          )]
                      ),
                      child:  DropdownButton<String>(
                          value:valueGroup,
                          isExpanded: true,
                          //menuMaxHeight: 350,
                          elevation: 0,
                          items: dropGroup.map((e) =>
                              DropdownMenuItem<String>(
                                  value: e,
                                  child: Center(child: Text(e))))
                              .toList(),
                          onChanged: (val) {
                            setState(() {
                              valueGroup = val.toString();
                              //                             //  _groupController.selectIndex.value=int.parse(_groupController.groups.value.where((element) => element.nameGroup==val.toString()) as String) ;
                            }
                            );
                          }
                      ),
                    ),
                    SizedBox(height: 20,),
                    Text('الوصف',style: TextStyle(color: thridColor),),
                    SizedBox(height: 5,),
                    Container(
                      width: MediaQuery.of(context).size.width*0.9,
                      //height: 35,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          color: fourthColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                              color: primaryColor,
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
                          fillColor:Colors.brown ,
                          // filled: true,
                          hintText: 'Enter your Product Or ADS',
                          hintStyle: TextStyle(color: thridColor,fontSize: 13),
                          //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.red, )),
                          //label: Text("E-mail",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white,),),

                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Obx(() =>_imageController.isLoading.value?Center(child: CircularProgressIndicator()):
                    Container(
                      height: 150,
                      //color: scontryColor,
                      child: ListView.builder(
                        //reverse: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: _imageController.imageProductId.value.length,
                          //shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return  InkWell(
                              onTap: (){
                                /*   Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                Apartment_Details(snapshot.data![index].apartmentId.toString())));*/
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: Colors.black12,

                                ),
                                child: Column(
                                  children: [
                                    Container(
                                     margin: EdgeInsets.only(bottom: 5),
                                      width: 100,
                                      height: 110,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image:DecorationImage(image: NetworkImage("$localhostip/product-image/${_imageController.imageProductId.value[index].image}",),fit: BoxFit.cover),
                                      ),
                                      child: SizedBox(height: 200,),
                                    ),
                                   InkWell(
                                     onTap: () async {
                                      await _imageController.deleteImage(_imageController.imageProductId.value[index].id);
                                      await _imageController.getImageById(product.id );
                                     },
                                     child: Container(
                                       padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                                         decoration: BoxDecoration(
                                           color: fourthColor,
                                           borderRadius: BorderRadius.circular(10)
                                         ),
                                         child: Row(
                                           children: [
                                             Icon(Icons.delete,color: Colors.red,size: 17,),
                                             Text("delete",style: TextStyle(fontSize: 12,color: Colors.red),),
                                           ],
                                         )),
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
                Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [

                        _imageController.isHasData.value?
                        InkWell(
                          onTap: () async {

                            await _imageController.postImage(product.id, _imageController.pickerImage);
                            await _imageController.getImageById(product.id);
                            //getImageById(productsModel);
                            _imageController.isHasData.value=false;
                          },
                          child: Container(
                              width: 130,
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(50)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.upload_file_rounded,color: fourthColor,),
                                  Text(" تحميل الصورة",style: TextStyle(fontSize: 12,color: fourthColor),),
                                ],
                              )),
                        ):
                        InkWell(
                          onTap: () async {
                            _imageController.pickerImage.clear();
                            await _imageController.pickerGallery();
                          },
                          child: Container(
                              width: 130,
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(50)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.image,color: fourthColor,),
                                  Text("أضافة الصور",style: TextStyle(fontSize: 12,color: fourthColor),),
                                ],
                              )),
                        ),
                      ],
                    ),),

                    SizedBox(height: 20,),
                    Center(
                      child:Obx(()=>_productsController.isLoading.value?CircularProgressIndicator():
                      InkWell(
                        onTap: () async {
                          if (_formkey.currentState!.validate()) {
                            await _productsController.updateProducts(
                                ProductsModel(id: product.id,
                                  group:valueGroup.toString()  ,
                                  name: productname.text,
                                  currency: valueCerrunty.toString(),
                                  price: price.text,
                                  description: description.text,
                                  createdAt: DateTime.now(),
                                  updatedAt: DateTime.now(),
                                ),
                                );
                          }

                        },
                        child: Container(
                            width: 180,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.circular(50)
                            ),
                            child: Center(child: Text(" حفظ التعديلات",style: TextStyle(fontSize: 16,color: fourthColor),))),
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
      ),
    );
  }
}


