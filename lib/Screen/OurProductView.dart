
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
import 'package:guyon/containt/ConactWhatsapp.dart';
import 'package:guyon/containt/convertDateTime.dart';
import 'package:guyon/main.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../containt/AppColors.dart';

class OurProductView extends StatefulWidget {
  final ProductsModel products;
  const OurProductView(this.products, {super.key});

  @override
  State<OurProductView> createState() => _ViewDetailsState(products );
}

class _ViewDetailsState extends State<OurProductView> {
  final ProductsModel product;
  _ViewDetailsState( this.product);
  CommentController _commentController=Get.put(CommentController());
  FollowersController _followersController=Get.put(FollowersController());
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
      color: fourthColor,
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
                      child: Icon(Icons.arrow_back_outlined,size: 25,color:thridColor,)),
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
                    //--------------------------------------------------------------------------------
                 Column(
                children: [
                CarouselSlider.builder(
                itemCount: product.image?.length,
                itemBuilder: (context, index, realindex) {
                  var im = product.image?[index].image;
                  return im.toString().isImageFileName ? Image.network("http://$localhostip/ourproduct-image/${im}", height: 450, fit: BoxFit.cover,) :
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
                    bottom: 8.0),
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
              SizedBox(),
              SizedBox(),
            ],
          ),
                    //--------------------------------------------------------------------------------

                    Container(
                      margin: EdgeInsets.all(20),
                      width: double.infinity,
                      height: 100,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              InkWell(
                                onTap: () async {
                                  CheckWhatsapp(context);
                                },
                                child:Icon(CupertinoIcons.phone_circle_fill,color: primaryColor,size: 40,),
                              ),


                            ],
                          ),
                          Row(
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text("${product.name}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: thridColor),),
                                  Text("Youser",style: TextStyle(color: thridColor),),
                                  Text(" ${timeAgo(product.createdAt)}",style: TextStyle(fontSize: 12,color: primaryColor),)
                                ],
                              ),
                              SizedBox(width: 10,),
                              Container(
                                height: 50,
                                width: 50,
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.black38,
                                  borderRadius: BorderRadius.circular(50),
                                  image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                                ),
                                // child: Image.asset("images/2.jpg"),
                              ),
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
                              Text("الوصف",style: TextStyle(fontSize: 12,fontWeight:FontWeight.bold,color: thridColor,),),
                              Text("رقم المنتج: ${product.id}",style: TextStyle(fontSize: 12,fontWeight:FontWeight.bold,color: Colors.red,),),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${(product.price).split('.').first} ${product.currency}",style: TextStyle(fontSize: 10,color: Colors.red,),),
                              SizedBox(),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Center(child: Text("${product.description}",style: TextStyle(fontSize: 12,color: thridColor),)),

                        ],
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20,),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom,)
            ],
          ),
        ),
      ),
    );
  }
}
