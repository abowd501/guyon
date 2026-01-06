



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/containt/AppColors.dart';

import '../Controllers/LikeController.dart';
import '../containt/convertDateTime.dart';
import '../main.dart';
import 'ViewDetails.dart';

class SearchScreaan extends StatefulWidget {
  const SearchScreaan({super.key});

  @override
  State<SearchScreaan> createState() => _SearchScreaanState();
}

class _SearchScreaanState extends State<SearchScreaan> {
  TextEditingController _search=TextEditingController();
  ProductsController _pro=Get.put(ProductsController());

  List catgaries=[
  "الكل",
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

//-------------------------------------------------------------------------------------------------
  final  scrollController=ScrollController();
  scrollList() async {
    if(scrollController.position.pixels==scrollController.position.maxScrollExtent){
      print("call not do here");
      _pro.hasMoreData.value=true;
      //_pro.currentPage+=1;
      await _pro.searchProducts('');
    }else{
      print("call not do here");
    }

  }
//-------------------------------------------------------------------------------------------------
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    scrollController.addListener(scrollList);
    _pro.catgreisIndex.value=0;

    _pro.searchcurrentPage.value=1;
    _pro.searchProductlist.value.clear();
    _pro.searchProducts('');

  }
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Container(
        child: SingleChildScrollView(
          controller: scrollController,
          child: SafeArea(
            child: Column(
              children: [
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     /* Container(
                        height: 30,
                        width: 90,
                        padding: EdgeInsets.all(0),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(10),
                         // image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                        ),
                         child: Center(child: Text("يسر",style: TextStyle(color: Colors.white,fontSize: 18),)),
                      ),*/
                      Container(
                        width: MediaQuery.of(context).size.width*0.7,
                        height: 35,
                        margin: EdgeInsets.only(right: 30,left: 5),
                        child: TextFormField(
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
                                  _pro.searchProductlist.value.clear();
                                  _pro.searchProducts(_search.text.toString());
                                },
                                child: Icon(Icons.search,color: Theme.of(context).primaryColor,size: 20,)),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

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
                              _pro.searchProductlist.value.clear();
                              index==0?_pro.searchProducts(''):_pro.searchProducts(catgaries[index]);
                            },
                            child:Obx(()=> Container(
                              //width: 120,
                              padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                              margin: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  color: _pro.catgreisIndex.value!=index?Theme.of(context).primaryColor:Theme.of(context).scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [BoxShadow(
                                      color: _pro.catgreisIndex.value!=index?Theme.of(context).scaffoldBackgroundColor:Theme.of(context).primaryColor,
                                      blurRadius: 1,
                                      spreadRadius: 0
                                  )]
                              ),
                              child: Center(child: Text("${catgaries[index]}",style: TextStyle(color: _pro.catgreisIndex.value!=index?Theme.of(context).scaffoldBackgroundColor:Theme.of(context).canvasColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                            )),
                          ),
                        );
                      }
                  ),
                ),
               SizedBox(height: 10,),
               /* Row(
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
                ),*/
                Obx(() {
                  return _pro.isLoading.value?
                  Center(
                    child: CircularProgressIndicator(),
                  ):Container(
                    margin:EdgeInsets.symmetric(horizontal: 10) ,
                    child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,
                            crossAxisSpacing: 5.0,mainAxisSpacing: 0.0,mainAxisExtent: 265.0),
                        itemCount:_pro.hasMoreSreachData.value?_pro.searchProductlist.value.length+1
                            :_pro.searchProductlist.value.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (ctx, index) {
                          if(index<_pro.searchProductlist.value.length){
                            return InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails(_pro.searchProductlist.value[index],index)));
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
                                        image:DecorationImage(image: NetworkImage("$localhostip/product-image/${_pro.searchProductlist.value[index].image?.first.image}",),fit: BoxFit.cover),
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
                                          Text("${_pro.searchProductlist.value[index].name} ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Theme.of(context).canvasColor),),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text("${(_pro.searchProductlist.value[index].price).split('.').first} ${_pro.searchProductlist.value[index].currency}",style: TextStyle(fontSize: 8,color: Colors.red,),),
                                              Text("${_pro.searchProductlist.value[index].group}  ",style: TextStyle(fontSize: 8,color: Theme.of(context).primaryColor,),),

                                            ],
                                          ),
                                          Text("${_pro.searchProductlist.value[index].user?.storeName}  ",style: TextStyle(fontSize: 10,color: Theme.of(context).canvasColor),),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.location_on,size: 12,color:Theme.of(context).primaryColor,),
                                                  Text("${_pro.searchProductlist.value[index].user?.country} - ${_pro.searchProductlist.value[index].user?.city}",style: TextStyle(fontSize: 8,color: Theme.of(context).canvasColor),),
                                                ],
                                              ),
                                              Text("منذ ${timeAgo(_pro.searchProductlist.value[index].createdAt)}  ",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold,color:Theme.of(context).primaryColor),),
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
                Obx(() => _pro.hasMoreData.value?Center(child: CircularProgressIndicator()):SizedBox()),

              ],
            ),
          ),
        ),
      ),
    );;
  }
}
