import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:guyon/Controllers/LikeController.dart';
import 'package:guyon/Controllers/ProductsController.dart';
import 'package:guyon/Model/ProductsModel.dart';

import '../containt/AppColors.dart';
import '../containt/convertDateTime.dart';
import '../main.dart';
import 'ViewDetails.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  LikesController _like=Get.put(LikesController());
  @override
  void initState() {
    // TODO: implement initState
    _like.getLikes();
  }
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Container(

        padding: EdgeInsets.all(5),
        //color: Colors.teal.shade50.withOpacity(0.5),

        child: SingleChildScrollView(
          child: Column(
           // textDirection: TextDirection.rtl,
            children: [
              SafeArea(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 10,),
                    Container(
                      height: 30,
                      width: 90,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(10),
                        image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                      ),
                      // child: Image.asset("images/2.jpg"),
                    ),

                  ],
                ),
              ),
              SizedBox(height: 30,),
              Container(
                  width:double.infinity,child: Text("قائمة المفضلة",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor),)),
              Obx(() {
                return _like.isLoading.value?
                Center(
                  child: CircularProgressIndicator(),
                ):Container(
                  margin:EdgeInsets.symmetric(horizontal: 10) ,
                  child: ListView.builder(
                      itemCount:_like.likes.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        return InkWell(
                          onTap: () {
                           Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails(_like.likes.value[index],index)));
                          },
                          child:Container(
                            margin: EdgeInsets.symmetric(vertical: 5,horizontal: 0),
                            decoration: BoxDecoration(
                                color: Theme.of(context).scaffoldBackgroundColor,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [BoxShadow(
                                    color: Theme.of(context).secondaryHeaderColor,
                                    blurRadius: 7,
                                    spreadRadius: 1
                                )]
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(left: 30),
                                  width: 150,
                                  height: 130,
                                  decoration: BoxDecoration(
                                      image:DecorationImage(image: NetworkImage("$localhostip/product-image/${_like.likes.value[index].image?.first.image}",),fit: BoxFit.cover),
                                      borderRadius: BorderRadius.only(topRight: Radius.circular(20),bottomRight: Radius.circular(20))
                                  ),
                                  child: SizedBox(height: 200,),
                                ),
                                Container(
                                  width: 140,
                                  height: 90,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                     Text("${_like.likes.value[index].user?.storeName}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Theme.of(context).canvasColor),),

                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("${_like.likes.value[index]!.price.split('.').first} ${_like.likes.value[index].currency}",style: TextStyle(fontSize: 10,color: Colors.red),),
                                          Obx(() =>  InkWell(
                                            onTap: ()  async {
                                              await _like.likeAndDisLike(_like.likes.value[index]);
                                              _like.getLikes();
                                            },
                                            child:_like.likes.value[index].likes==false?Icon(Icons.bookmark,color: Colors.red,size: 25,):
                                            Icon(Icons.bookmark_border,color: Theme.of(context).canvasColor,size: 25,) ,
                                          ),),
                                        ],
                                      ),
                                      Text("${_like.likes.value[index].group}",style: TextStyle(fontSize: 10,color: Theme.of(context).canvasColor),),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("منذ ${timeAgo(_like.likes.value[index].createdAt)}  ",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Theme.of(context).primaryColor),),
                                          Row(
                                            children: [
                                              Icon(Icons.location_on,size: 10,color: Theme.of(context).primaryColor,),
                                              Text("${_like.likes.value[index].user?.country} - ${_like.likes.value[index].user?.city}",style: TextStyle(fontSize: 8,color: Theme.of(context).primaryColor),),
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
             SizedBox(height: 30,)
            ],
          ),
        )
      ),
    );
  }
}
