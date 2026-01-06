import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Controllers/LikeController.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Screen/Ads.dart';
import 'package:guyon/Screen/Myaccount.dart';
import 'package:guyon/Screen/Note.dart';
import 'package:guyon/Screen/OurProductView.dart';
import 'package:guyon/Screen/SearchScreen.dart';
import 'package:guyon/Screen/ViewDetails.dart';
import 'package:guyon/containt/AppColors.dart';
import 'package:guyon/containt/convertDateTime.dart';
import 'package:guyon/main.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../Controllers/OurproductsController.dart';
import '../Model/ProductsModel.dart';
import 'SearchProductScreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  //final OurProductsController _pro=Get.put(OurProductsController());
  final ProductsController _pro=Get.put(ProductsController());
 // final GroupController _group=Get.put(GroupController());
  final LikesController _like=Get.put(LikesController());
  //final LikesController _like=Get.put(LikesController());

  TextEditingController _search=TextEditingController();
  FocusNode _focusNode=FocusNode();
   List servces=[
    'أجهزة وألكترونيات',
     'ملابس',
    ' مركبات وسيارات',
    '  تحف وهدايا',
    '  عقارات ',
    '  أدوات ومعدات ',
    '  مأكولات ',
    '  أدوات مكتبية ',
  ];
   List _servceIcons=[
     Icon(Icons.phone_iphone_rounded,size: 40,),
     Icon(Icons.shopify,size: 40,),
     Icon(CupertinoIcons.car_detailed,size: 40,),
     Icon(CupertinoIcons.gift_fill,size: 40,),
     Icon(Icons.map_outlined,size: 40,),
     Icon(CupertinoIcons.hammer_fill,size: 38,),
     Icon(Icons.coffee,size: 38,),
     Icon(Icons.menu_book_outlined,size: 38),
   ];
  final  scrollController=ScrollController();
   scrollList() async {
       if(scrollController.position.pixels==scrollController.position.maxScrollExtent){
         print("call not do here");
         _pro.hasMoreData.value=true;
         //_pro.currentPage+=1;
         await _pro.getProducts();
       }else{
         print("call not do here");
       }

   }
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pro.getProducts();
    scrollController.addListener(scrollList);
    _focusNode.addListener(() {
      if(_focusNode.hasFocus){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchProductScreaan()));
        _focusNode.dispose();
      }

    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SingleChildScrollView(
        controller: scrollController,
        child: SafeArea(
          child: Column(
            children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Container(
                    height: 30,
                    width: 120,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(10),
                      image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                    ),
                    // child: Image.asset("images/2.jpg"),
                  ),


                      /*InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => NoteScreen()));

                          },
                          child: Icon(Icons.notifications_none_sharp,color: thridColor,size: 25,)),*/
                    ],
                  ),


                ),

                SizedBox(height: 160, child: ads(),),
                SizedBox(height: 10,),
                Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                   // width: 100,
                    padding: EdgeInsets.symmetric(horizontal: 20,vertical: 2),
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor
                        ,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(
                            color: Theme.of(context).primaryColor,
                            blurRadius: 1,
                            spreadRadius: 0
                        )]
                    ),
                    child: Center(child: Text("أبرز التصنيفات",style: TextStyle(color: Theme.of(context).canvasColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                  ),
                ],
              ),
                SizedBox(height: 75,
                  child: ListView.builder(
                    //reverse: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: servces.length,
                      //shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return  InkWell(
                          onTap: () async {
                            /* String url='whatsapp://send?phone=772240568';
                            if(await canLaunchUrlString(url)){
                            await launchUrlString(url);
                           // print(packageName);
                            }else{
                            throw "5555555555555555555555555";
                            }*/
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                _servceIcons[index],
                                Text("${servces[index]}",style: TextStyle(fontSize: 10,color: Theme.of(context).canvasColor),)
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: (){
                        //_pro.isSorted.value=false;
                        //_pro.getProducts();
                       // _pro.Products.value.sort();
                        _pro.Products.obs.value.refresh();
                      },
                      child:Obx(()=> Container(
                        width: 100,
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _pro.isSorted.value?Theme.of(context).primaryColor:Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(
                                color: _pro.isSorted.value?Theme.of(context).scaffoldBackgroundColor:Theme.of(context).primaryColor,
                                blurRadius: 1,
                                spreadRadius: 0
                            )]
                        ),
                        child: Center(child: Text("الاحدث",style: TextStyle(color: _pro.isSorted.value?Theme.of(context).scaffoldBackgroundColor:Theme.of(context).canvasColor,fontWeight: FontWeight.bold,fontSize: 13),)),
                      )),
                    ),
                   /* InkWell(
                      onTap: (){
                        _pro.isSorted.value=true;
                        _pro.getProducts();
                        _pro.Products.value.sort((a,b)=>a.name.compareTo(b.name));
                        _pro.Products.refresh();
                        _pro.Products.refresh();

                      },
                      child:Obx(()=> Container(
                        width: 100,
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _pro.isSorted.value?fourthColor:primaryColor,
                          borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(
                                color: _pro.isSorted.value?primaryColor:fourthColor,
                                blurRadius: 1,
                                spreadRadius: 0
                            )]
                        ),
                        child: Center(child: Text("الافضل",style: TextStyle(color: _pro.isSorted.value?thridColor:fourthColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                      )),
                    ),*/
                  ],
                ),
              Obx(() {
                return _pro.isLoading.value?
                Center(
                  child: CircularProgressIndicator(),
                ):Container(
                  margin:EdgeInsets.symmetric(horizontal: 10) ,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,
                          crossAxisSpacing: 5.0,mainAxisSpacing: 0.0,mainAxisExtent: 265.0),
                      itemCount:_pro.hasMoreData.value?_pro.Products.value.length+1:_pro.Products.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      //controller: _scrollController,
                      itemBuilder: (ctx, index) {
                        if(index<_pro.Products.value.length){
                          return InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails(_pro.Products.value[index],index)));
                            },
                            child: Container(
                              margin: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                  color: Theme.of(context).scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [BoxShadow(
                                      color: Theme.of(context).secondaryHeaderColor,
                                      blurRadius: 7,
                                      spreadRadius: 1
                                  )]
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    //margin: EdgeInsets.only(top: 5),
                                    width: 160,
                                    height: 160,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15)),
                                      image:DecorationImage(image: NetworkImage("$localhostip/product-image/${_pro.Products.value[index].image?.first.image}"??'',),fit: BoxFit.cover),
                                    ),
                                    child: SizedBox(height: 200,),
                                  ),
                                  Container(
                                    width: 160,
                                    //height: 110,
                                    padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("${_pro.Products.value[index].name} ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Theme.of(context).canvasColor),),
                                        Row(

                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("${(_pro.Products.value[index].price).split('.').first} ${_pro.Products.value[index].currency}",style: TextStyle(fontSize: 8,color: Colors.red,),),
                                            Obx(() =>  Text("${_pro.Products.value[index].group}  ",style: TextStyle(fontSize: 8,color: Theme.of(context).primaryColor,),),),

                                          ],
                                        ),
                                        Text("${_pro.Products.value[index].user?.storeName}  ",style: TextStyle(fontSize: 10,color: Theme.of(context).canvasColor,),),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(Icons.location_on,size: 12,color:Theme.of(context).primaryColor,),
                                                Text("${_pro.Products.value[index].user?.country} - ${_pro.Products.value[index].user?.city}",style: TextStyle(fontSize: 8,color: Theme.of(context).canvasColor),),
                                              ],
                                            ),
                                            Text("منذ ${timeAgo(_pro.Products.value[index].createdAt)}  ",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold,color:Theme.of(context).primaryColor),),

                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        }
                      }),
                );
              }),
                /*Obx(() {
                return _pro.isLoading.value?
                    Center(
                      child: CircularProgressIndicator(),
                    ):Container(
                      margin:EdgeInsets.symmetric(horizontal: 10) ,
                      child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,
                          crossAxisSpacing: 5.0,mainAxisSpacing: 0.0,mainAxisExtent: 265.0),
                      itemCount:_pro.hasMoreData.value?_pro.Products.value.length+1:_pro.Products.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      //controller: _scrollController,
                      itemBuilder: (ctx, index) {
                        if(index<_pro.Products.value.length){
                        return InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => OurProductView(_pro.Products.value[index])));
                          },
                          child: Container(
                            margin: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                color: fourthColor,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [BoxShadow(
                                    color: scontryColor,
                                    blurRadius: 7,
                                    spreadRadius: 1
                                )]
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  //margin: EdgeInsets.only(top: 5),
                                  width: 160,
                                  height: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15)),
                                    image:DecorationImage(image: NetworkImage("$localhostip/ourproduct-image/${_pro.Products.value[index].image?.first.image}",),fit: BoxFit.cover),
                                  ),
                                  child: SizedBox(height: 200,),
                                ),
                                Container(
                                  width: 160,
                                  //height: 110,
                                  padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("${_pro.Products.value[index].name} ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: thridColor),),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("${(_pro.Products.value[index].price).split('.').first} ${_pro.Products.value[index].currency}",style: TextStyle(fontSize: 8,color: Colors.red,),),
                                         /*Obx(() =>  InkWell(
                                            onTap: ()  async {
                                              await _like.likeAndDisLike(_pro.Products.value[index]);
                                             _pro.checkLiked(_pro.Products.value[index]);

                                            },
                                            child:_pro.Products.value[index].likes==true?Icon(CupertinoIcons.heart_fill,color: Colors.red,size: 22,):
                                            Icon(CupertinoIcons.heart,color: thridColor,size: 22,) ,
                                          ),),*/

                                  ],
                                      ),
                                     // Text("${_pro.Products.value[index].user?.storeName}  ",style: TextStyle(fontSize: 10,color: thridColor,),),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("منذ ${timeAgo(_pro.Products.value[index].createdAt)}  ",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold,color:primaryColor),),
                                          Row(
                                            children: [
                                              Icon(Icons.location_on,size: 12,color:primaryColor,),
                                             // Text("${_pro.Products.value[index].country},${_pro.Products.value[index].user?.city}",style: TextStyle(fontSize: 6,color: thridColor),),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                        }
                      }),
                    );
              }),*/
                Obx(() => _pro.hasMoreData.value?Center(child: CircularProgressIndicator()):SizedBox()),


            ],
          ),
        ),
      ),
    );
  }
}


