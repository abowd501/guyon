

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/Screen/OurProductView.dart';
import 'package:guyon/containt/AppColors.dart';

import '../Controllers/OurproductsController.dart';
import '../containt/convertDateTime.dart';
import '../main.dart';
import 'ViewDetails.dart';

class SearchProductScreaan extends StatefulWidget {
  const SearchProductScreaan({super.key});

  @override
  State<SearchProductScreaan> createState() => _SearchScreaanState();
}

class _SearchScreaanState extends State<SearchProductScreaan> {
  TextEditingController _search=TextEditingController();
  OurProductsController _pro=Get.put(OurProductsController());
  List catgaries=[
    "الكل",
    "أجهزة وألكترونيات",
    "ملابس",
    "عقارات",
    "مركبات وسيارات",
    "هدايا وتحف",
    "أدوات ومعدات",
    "أدوات مكتبية",
    "تحف وهدايا",
    "مأكولات",
    "أخرى",
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pro.catgreisIndex.value=0;
    _pro.searchcurrentPage.value=1;
    _pro.search_Products.value.clear();
    _pro.searchProducts(' ');
  }
  @override
  Widget build(BuildContext context) {
    return Material(
      color: fourthColor,
      child: Container(
        child: SingleChildScrollView(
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
                        width: 90,
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: thridColor,
                          borderRadius: BorderRadius.circular(10),
                          image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                        ),
                        // child: Image.asset("images/2.jpg"),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width*0.5,
                        height: 25,
                        margin: EdgeInsets.only(right: 30,left: 5),
                        child: TextField(
                          controller: _search,
                          keyboardType: TextInputType.emailAddress,
                          textDirection: TextDirection.rtl,
                          focusNode: FocusNode(skipTraversal: true),
                          decoration: InputDecoration(
                            fillColor:Colors.brown ,
                            // filled: true,
                            border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Colors.black, )),
                            // label: Text("E-mail",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white,),),
                            prefixIcon:InkWell(
                                onTap: (){
                                   _pro.searchcurrentPage.value=1;
                                   _pro.search_Products.value.clear();
                                  _pro.searchProducts(_search.text.toString());
                                },
                                child: Icon(Icons.search,color: primaryColor,size: 20,)),
                          ),
                        ),
                      ),
                      InkWell(
                          onTap: (){
                            //Navigator.push(context, MaterialPageRoute(builder: (context) => NoteScreen()));

                          },
                          child: Icon(Icons.notifications_none_sharp,color: thridColor,size: 25,)),
                    ],
                  ),
                ),


                SizedBox(height: 10,),
                SizedBox(height: 10,),
                SizedBox(height: 45,
                  child: ListView.builder(
                    //reverse: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: catgaries.length,
                      //shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return  Padding(
                          padding: const EdgeInsets.all(0.0),
                          child: InkWell(
                            onTap: (){
                              _pro.catgreisIndex.value=index;
                              _pro.searchcurrentPage.value=1;
                              _pro.search_Products.value.clear();
                              index==0?_pro.searchProducts(''):_pro.searchProducts(catgaries[index]);
                             // _pro.Products.value.sort();
                             // _pro.Products.obs.value.refresh();
                            },
                            child:Obx(()=> Container(
                              width: 80,
                              padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                              margin: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  color: _pro.catgreisIndex.value!=index?primaryColor:fourthColor,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [BoxShadow(
                                      color: _pro.catgreisIndex.value!=index?fourthColor:primaryColor,
                                      blurRadius: 1,
                                      spreadRadius: 0
                                  )]
                              ),
                              child: Center(child: Text("${catgaries[index]}",style: TextStyle(color: _pro.catgreisIndex.value!=index?fourthColor:thridColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                            )),
                          ),
                        );
                      }
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: (){
                        _pro.isSorted.value=false;
                        _pro.getProducts();
                        _pro.Products.value.sort();
                        _pro.Products.obs.value.refresh();
                      },
                      child:Obx(()=> Container(
                        width: 100,
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: _pro.isSorted.value?primaryColor:fourthColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(
                                color: _pro.isSorted.value?fourthColor:primaryColor,
                                blurRadius: 1,
                                spreadRadius: 0
                            )]
                        ),
                        child: Center(child: Text("الاحدث",style: TextStyle(color: _pro.isSorted.value?fourthColor:thridColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                      )),
                    ),
                    InkWell(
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
                    ),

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
                        itemCount:_pro.search_Products.value.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (ctx, index) {

                          return InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => OurProductView(_pro.search_Products.value[index])));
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
                                      image:DecorationImage(image: NetworkImage("http://$localhostip/ourproduct-image/${_pro.search_Products.value[index].image?.first.image}",),fit: BoxFit.cover),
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
                                        Text("${_pro.search_Products.value[index].name} ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: thridColor),),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("${(_pro.search_Products.value[index].price).split('.').first} ${_pro.search_Products.value[index].currency}",style: TextStyle(fontSize: 8,color: Colors.red,),),
                                          ],
                                        ),
                                        //Text("${_pro.search_Products.value[index].user?.storeName}  ",style: TextStyle(fontSize: 10,color: thridColor),),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("منذ ${timeAgo(_pro.search_Products.value[index].createdAt)}  ",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold,color:primaryColor),),
                                            Row(
                                              children: [
                                                Icon(Icons.location_on,size: 12,color:primaryColor,),
                                                Text("تريم",style: TextStyle(fontSize: 6,color: thridColor),),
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
                        }),
                  );
                }),
                /*GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,
                      crossAxisSpacing: 0.0,mainAxisSpacing: 0.0,mainAxisExtent: 280.0),
                    itemCount: 9,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (ctx, index) {

                      return InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails()));
                        },
                        child: Container(
                          margin: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [BoxShadow(
                                  color: Colors.teal.shade100,
                                  blurRadius: 7,
                                  spreadRadius: 1
                              )]
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 20),
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  image:DecorationImage(image: AssetImage("images/1.jpg",),fit: BoxFit.cover),
                                ),
                                child: SizedBox(height: 200,),
                              ),
                              Container(
                                width: 160,
                                height: 110,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Guyon stor",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold),),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text("6000 RY",style: TextStyle(fontSize: 15,color: Colors.teal,),),
                                        Icon(CupertinoIcons.heart_fill,color: Colors.red,size: 30,)
                                      ],
                                    ),
                                    Text("Guoyn Stor App",style: TextStyle(fontSize: 15,),),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text("منذ 10 ساعات",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: Colors.teal),),
                                        Row(
                                          children: [
                                            Icon(Icons.location_on,size: 15,color: Colors.teal,),
                                            Text("YE,تريم",style: TextStyle(fontSize: 10,color: Colors.teal),),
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
                    }),*/

              ],
            ),
          ),
        ),
      ),
    );;
  }
}
