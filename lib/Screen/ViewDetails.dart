
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:guyon/Controllers/CommentController.dart';
import 'package:guyon/Controllers/FollowerControlller.dart';
import 'package:guyon/Controllers/LikeController.dart';
import 'package:guyon/Model/CommentModel.dart';
import 'package:guyon/Model/FollowersModel.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/containt/convertDateTime.dart';
import 'package:guyon/main.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:whatsapp/whatsapp.dart';

import '../Controllers/ProductsController.dart';
import '../Model/UsersModel.dart';
import '../containt/AppColors.dart';

class ViewDetails extends StatefulWidget {
  final ProductsModel products;
  final int index;
  const ViewDetails(this.products,this.index, {super.key});

  @override
  State<ViewDetails> createState() => _ViewDetailsState(products ,index);
}

class _ViewDetailsState extends State<ViewDetails> {
  late final ProductsModel product;
  final int index;
  _ViewDetailsState( this.product,this.index);
  CommentController _commentController=Get.put(CommentController());
  FollowersController _followersController=Get.put(FollowersController());
  final ProductsController _pro=Get.put(ProductsController());

  LikesController _like=Get.put(LikesController());
  TextEditingController _content=TextEditingController();
  int myacount=0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _commentController.getComment(product.id);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Container(
        child: SingleChildScrollView(
          reverse:!MediaQuery.of(context).viewInsets.bottom.isFinite?false:true ,
          child: Column(
            children: [
              SafeArea(child: SizedBox(height: 10,)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                      onTap:(){
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back_outlined,size: 25,color:Theme.of(context).canvasColor,)),
                  Container(
                    height: 25,
                    width: 90,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(10),
                      image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                    ),
                    // child: Image.asset("images/2.jpg"),
                  ),
                  //SizedBox(width: 10,),
                ],
              ),
              SizedBox(height: 10,),
              SizedBox(height: 10,),
              Container(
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
                    Column(
                      children: [
                        CarouselSlider.builder(
                          itemCount: product.image?.length,
                          itemBuilder: (context, index, realindex) {
                            var im = product.image?[index].image;
                            return im.toString().isImageFileName ? Image.network("$localhostip/product-image/${im}", height: 450, fit: BoxFit.cover,) :
                            Container(
                              height: 450,);
                          },
                          options: CarouselOptions(
                              disableCenter: true,
                              animateToClosest: true,
                              reverse: true,
                              height: 450,
                              //  autoPlay: true,
                              // autoPlayCurve: Curves.fastLinearToSlowEaseIn,
                              // autoPlayAnimationDuration: const Duration(milliseconds: 3000),
                              // autoPlayInterval: const Duration(seconds: 2),
                              //enlargeCenterPage: true,
                              aspectRatio: 1.2,
                              viewportFraction: 1.0,
                              onPageChanged: (index, reason) {
                                // setState((){
                                myacount = index;
                                //  });
                              }
                          ),
                        ),
                        SizedBox(height: 10,),
                        Padding(
                          padding: const EdgeInsets.only(
                              bottom: 0.0),
                          child: AnimatedSmoothIndicator(
                            activeIndex: 1,
                            count: product.image?.length??1,
                            effect: const WormEffect(
                              dotColor: Colors.black,
                              dotHeight: 8,
                              dotWidth: 8,
                            ),

                          ),
                        ),

                      ],
                    ),
                   /* InkWell(
                      onTap: () async {;
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 7),
                              decoration: BoxDecoration(
                                 // color: primaryColor,
                                  borderRadius: BorderRadius.circular(20)
                              ),
                              child: Column(
                                children: [
                                  Icon(CupertinoIcons.phone_circle_fill,color: primaryColor,size: 35,),
                                   Center(child: Text("تواصل",style: TextStyle(color: thridColor,fontWeight: FontWeight.bold,fontSize: 14),)),

                                ],
                              ),),



                          ],
                        ),
                      ),
                    ),*/

                    Container(
                      margin: EdgeInsets.all(20),
                      width: double.infinity,
                      height: 100,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [

                              Container(
                                height: 60,
                                width: 60,
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.black38,
                                  borderRadius: BorderRadius.circular(50),
                                  image:DecorationImage(image: NetworkImage("$localhostip/${product.user?.image}",),fit: BoxFit.cover),
                                    boxShadow: [BoxShadow(
                                        color: Theme.of(context).secondaryHeaderColor,
                                        blurRadius: 3,
                                        spreadRadius: 5
                                    )]
                                ),
                                // child: Image.asset("images/2.jpg"),
                              ),
                              SizedBox(width: 10,),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${product.name}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor),),
                                  Text("${product.user?.storeName}",style: TextStyle(color: Theme.of(context).canvasColor),),
                                  //Text("${product.user?.country} - ${product.user?.city}",style: TextStyle(fontSize: 12,color: thridColor),),

                                  Text(" ${timeAgo(product.createdAt)}",style: TextStyle(fontSize: 12,color: Theme.of(context).primaryColor),)
                                ],
                              ),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  Column(
                                    children: [
                                      InkWell(
                                        onTap: () async {
                                          await _like.likeAndDisLike(product);
                                          var element=ProductsModel(id: _pro.Products.value[index].id, group: _pro.Products.value[index].group, name: _pro.Products.value[index].name, currency: _pro.Products.value[index].currency, price: _pro.Products.value[index].price, description: _pro.Products.value[index].description, createdAt: _pro.Products.value[index].createdAt, updatedAt: _pro.Products.value[index].updatedAt,
                                              image: _pro.Products.value[index].image, user: _pro.Products.value[index].user,likes: _pro.Products.value[index].likes==true?false:true,isfollowed: _pro.Products.value[index].isfollowed
                                          ) ;
                                          _pro.Products.remove(product);
                                          _pro.Products.value.insert(index, element);
                                          _pro.Products.refresh();
                                        },
                                        child: CircleAvatar(
                                          // padding: const EdgeInsets.all(8.0),
                                          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                                          child: Obx(()=>_pro.Products.value[index].likes==false?Icon(Icons.bookmark_border_outlined,color: Theme.of(context).primaryColor,size: 30,)
                                              :Icon(Icons.bookmark,color: Colors.red,size: 30,),
                                          ),
                                        ),),
                                      Obx(()=>_pro.Products.value[index].likes==false?Text("حفظ",style: TextStyle(color: Theme.of(context).canvasColor,fontWeight: FontWeight.bold,fontSize: 11),)
                                          :Text("تم",style: TextStyle(color: Theme.of(context).canvasColor,fontWeight: FontWeight.bold,fontSize: 11),),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 20,),
                                  InkWell(
                                    onTap: () async {
                                      String url='whatsapp://send?phone=${product.user?.phone}';
                                      if(await canLaunchUrlString(url)){
                                        await launchUrlString(url);
                                        // print(packageName);
                                      }else{
                                        throw "5555555555555555555555555";
                                      }
                                    },
                                    child:Column(
                                      children: [
                                        Icon(CupertinoIcons.phone_circle_fill,color: Theme.of(context).primaryColor,size: 35,),
                                        Center(child: Text("تواصل",style: TextStyle(color: Theme.of(context).canvasColor,fontWeight: FontWeight.bold,fontSize: 10),)),

                                      ],
                                    ),
                                  ),
                                ],
                              ),

                             /* InkWell(
                                onTap: () async {
                                  await _followersController.followingAndDisFollowing(FollowersModel(id: '1', followedId:_pro.Products.value[index].user!.id.toString()));
                                  var element=ProductsModel(id: _pro.Products.value[index].id, group: _pro.Products.value[index].group, name: _pro.Products.value[index].name, currency: _pro.Products.value[index].currency, price: _pro.Products.value[index].price, description: _pro.Products.value[index].description, createdAt: _pro.Products.value[index].createdAt, updatedAt: _pro.Products.value[index].updatedAt,
                                      image: _pro.Products.value[index].image, user: _pro.Products.value[index].user,likes: _pro.Products.value[index].likes,isfollowed:_pro.Products.value[index].isfollowed==true?false:true
                                  ) ;
                                  _pro.Products.removeAt(index);
                                  _pro.Products.value.insert(index, element);
                                  _pro.Products.refresh();
                                },
                                /*child:Obx(()=> Container(
                                  width: 70,
                                  padding: EdgeInsets.symmetric(horizontal: 5,vertical: 6),
                                  //margin: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                      color: _pro.Products.value[index].isfollowed==true?fourthColor:primaryColor,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [BoxShadow(
                                          color: _pro.Products.value[index].isfollowed==true?primaryColor:fourthColor,
                                          blurRadius: 1,
                                          spreadRadius: 0
                                      )]
                                  ),
                                  child: Center(child: Text("${_pro.Products.value[index].isfollowed==true?'الغاء':'تابع'}",style: TextStyle(color: _pro.Products.value[index].isfollowed==true?thridColor:fourthColor,fontWeight: FontWeight.bold,fontSize: 14),)),
                                )),*/
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [

                                    Column(
                                      children: [
                                        Icon(CupertinoIcons.phone_circle_fill,color: primaryColor,size: 35,),
                                        Center(child: Text("تواصل",style: TextStyle(color: thridColor,fontWeight: FontWeight.bold,fontSize: 10),)),

                                      ],
                                    ),
                                    SizedBox(width: 20,),
                                    Column(
                                      children: [
                                        InkWell(
                                          onTap: () async {
                                            await _like.likeAndDisLike(product);
                                            var element=ProductsModel(id: _pro.Products.value[index].id, group: _pro.Products.value[index].group, name: _pro.Products.value[index].name, currency: _pro.Products.value[index].currency, price: _pro.Products.value[index].price, description: _pro.Products.value[index].description, createdAt: _pro.Products.value[index].createdAt, updatedAt: _pro.Products.value[index].updatedAt,
                                                image: _pro.Products.value[index].image, user: _pro.Products.value[index].user,likes: _pro.Products.value[index].likes==true?false:true,isfollowed: _pro.Products.value[index].isfollowed
                                            ) ;
                                            _pro.Products.remove(product);
                                            _pro.Products.value.insert(index, element);
                                            _pro.Products.refresh();
                                          },
                                          child: CircleAvatar(
                                            // padding: const EdgeInsets.all(8.0),
                                            backgroundColor: fourthColor,
                                            child: Obx(()=>_pro.Products.value[index].likes==false?Icon(Icons.bookmark_border_outlined,color: primaryColor,size: 30,)
                                                :Icon(Icons.bookmark,color: Colors.red,size: 30,),
                                            ),
                                          ),),
                                        Obx(()=>_pro.Products.value[index].likes==false?Text("حفظ",style: TextStyle(color: thridColor,fontWeight: FontWeight.bold,fontSize: 11),)
                                            :Text("تم",style: TextStyle(color: thridColor,fontWeight: FontWeight.bold,fontSize: 11),),
                                        ),

                                      ],
                                    ),
                                  ],
                                ),
                              ),*/
                            ],
                          ),

                        ],
                      ),
                    )
                  ],
                ),
              ),
              Container(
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
                      margin: EdgeInsets.all(20),
                      width: double.infinity,
                     // height: 110,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("الوصف",style: TextStyle(fontSize: 14,fontWeight:FontWeight.bold,color: Theme.of(context).canvasColor,),),
                              Text("رقم المنتج: ${product.id}",style: TextStyle(fontSize: 12,fontWeight:FontWeight.bold,color: Colors.red,),),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${(product.price).split('.').first} ${product.currency}",style: TextStyle(fontSize: 12,color: Colors.red,),),
                              Text("${product.user?.country} - ${product.user?.city}",style: TextStyle(fontSize: 13,color: Theme.of(context).canvasColor),),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Center(child: Text("${product.description}",style: TextStyle(fontSize: 12,color: Theme.of(context).canvasColor),)),

                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("اترك تعليق",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor),),

                    InkWell(
                      onTap: (){
                        if(_commentController.isCommentHdin.value==false){_commentController.isCommentHdin.value=true;}
                        else if(_commentController.isCommentHdin.value){_commentController.isCommentHdin.value=false;}
                      },
                      child: CircleAvatar(
                       // padding: const EdgeInsets.all(8.0),
                        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                        child: Obx(()=>_commentController.isCommentHdin.value?Icon(Icons.library_books ,color: Theme.of(context).primaryColor,size: 18,)
                            :Icon(Icons.close_rounded ,color: Theme.of(context).primaryColor,size: 18,),
                    ),
                      ),),

                  ],
                ),
              ),
              Obx(() {
                return _commentController.isLoading.value?
                Center(
                  child: CircularProgressIndicator(),
                ):_commentController.isCommentHdin.value?SizedBox(height: 5,)
                    :Container(
                  margin:EdgeInsets.symmetric(horizontal: 10) ,
                  child: ListView.builder(
                      itemCount:_commentController.comment.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        return InkWell(
                          onTap: () {
                            //Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails(2 as ProductsModel)));
                          },
                          child:Container(
                            //margin: EdgeInsets.symmetric(vertical: 2,horizontal: 0),
                            padding: EdgeInsets.symmetric(vertical: 5,horizontal: 4),
                            decoration: BoxDecoration(
                              color:Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: BorderRadius.only(topRight: Radius.circular(50),bottomRight: Radius.circular(50),topLeft: Radius.circular(20),bottomLeft: Radius.circular(20)),

                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: 45,
                                  width: 45,
                                  //padding: EdgeInsets.all(5),
                                  margin: EdgeInsets.symmetric(vertical: 3,horizontal: 3),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).primaryColor,
                                      borderRadius: BorderRadius.circular(50),
                                      image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),
                                      boxShadow: [BoxShadow(
                                          color: Theme.of(context).secondaryHeaderColor,
                                          blurRadius: 3,
                                          spreadRadius: 5
                                      )]

                                  ),
                                  // child: Image.asset("images/2.jpg"),
                                ),
                                Container(
                                  width: 160,
                                  // height: 90,
                                  margin: EdgeInsets.symmetric(horizontal: 10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("${_commentController.comment.value[index].user?.storeName}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: primaryColor),),
                                      Row(
                                        children: [
                                          Icon(Icons.edit_calendar,size: 13,color:Theme.of(context).primaryColor,),
                                          Text(" ${_commentController.comment.value[index].content}",style: TextStyle(fontSize: 11,color: Theme.of(context).canvasColor),),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                /* InkWell(
                            onTap: (){
                            },
                            child:Obx(()=> Container(
                              width: 50,
                              padding: EdgeInsets.symmetric(horizontal: 0,vertical: 4),
                              //margin: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [BoxShadow(
                                      color: fourthColor,
                                      blurRadius: 1,
                                      spreadRadius: 0
                                  )]
                              ),
                              child: Center(child: Text("${_commentController.comment.value[index].content }",style: TextStyle(color: fourthColor,fontWeight: FontWeight.bold,fontSize: 10),)),
                            )),
                          ),*/
                              ],
                            ),
                          ),
                        );
                      }),
                );
              }),
              SizedBox(height: 10,),

              Container(
                //padding: const EdgeInsets.all(8.0),
                margin: EdgeInsets.symmetric(horizontal: 22),
                child: Container(
                  width: double.infinity,
                  height: 40,
                  child: TextField(
                    controller: _content,
                    keyboardType: TextInputType.emailAddress,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      fillColor:Colors.brown ,
                      // filled: true,
                      border: OutlineInputBorder(gapPadding: 10,borderRadius: BorderRadius.circular(20),borderSide: BorderSide(color:Theme.of(context).primaryColor,width: 5.0 )),
                      label: Text("أكتب تعليقك",style: TextStyle(fontSize: 12,fontWeight: FontWeight.normal,color: Theme.of(context).canvasColor,),),
                     // hintText: 'أكتب تعليقك'

                    ),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                      onTap: (){
                        _commentController.postComment( product.id ,_content.text);
                        _commentController.isCommentHdin.value=false;
                        _content.clear();
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 20),
                        padding: EdgeInsets.symmetric(vertical: 5,horizontal: 30),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            borderRadius: BorderRadius.circular(20)
                          ),
                          child: Text("انشر",style: TextStyle(fontSize: 13,color: Theme.of(context).scaffoldBackgroundColor,fontWeight: FontWeight.bold),),
                      )),
                ],
              ),
              SizedBox(height: 10,),

              SizedBox(height: 20,),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom,)
            ],
          ),
        ),
      ),
    );
  }
}
