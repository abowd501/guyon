import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:guyon/Account.dart';
import 'package:guyon/Controllers/UserController.dart';
import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/Screen/EditeProduct.dart';
import 'package:guyon/containt/convertDateTime.dart';

import '../Controllers/FollowerControlller.dart';
import '../Controllers/ProductsController.dart';
import '../Model/FollowersModel.dart';
import '../Model/UsersModel.dart';
import '../containt/AppColors.dart';
import '../main.dart';
import 'ViewDetails.dart';

class MyaccountScreen extends StatefulWidget {
  const MyaccountScreen({super.key});

  @override
  State<MyaccountScreen> createState() => _MyaccountScreenState();
}

class _MyaccountScreenState extends State<MyaccountScreen> {
  final UserController _user=Get.put(UserController());
  final ProductsController _pro=Get.put(ProductsController());
  FollowersController _followersController=Get.put(FollowersController());
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _user.getUser();
    _pro.getUserProducts();
    _followersController.followers.value.clear();
    _followersController.following.value.clear();
    _followersController.getFollowing(1);
    _followersController.getFollowing(2);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child:Obx(()=>_user.isLoading.value?Center(child: CircularProgressIndicator(),):_user.Users.value.isEmpty?Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=>const AccountScreen()));
              /*showDialog(context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                              actionsPadding: EdgeInsets.all(20),
                              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                              actions: [
                                AccountScreen()
                              ],
                            );
                          },
                        );*/
            },
            child: Icon(Icons.list
              ,size: 30,color: Theme.of(context).primaryColor,),
          ),
          Center(child: Text("لاتوجد بيانات",style: TextStyle(color: thridColor),),),
        ],
      ): Container(
        //textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20,),
              SafeArea(
                child: Row(

                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                 /*   Container(
                      height: 30,
                      width: 90,
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(10),
                        image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),

                      ),
                      // child: Image.asset("images/2.jpg"),
                    ),*/


                    SizedBox(width: 15,),
                    InkWell(
                      onTap: (){
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>const AccountScreen()));
                        /*showDialog(context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                              actionsPadding: EdgeInsets.all(20),
                              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                              actions: [
                                AccountScreen()
                              ],
                            );
                          },
                        );*/
                      },
                      child: Icon(Icons.list
                        ,size: 30,color: Theme.of(context).primaryColor,),
                    ),
                    SizedBox(width: 10,),
                    Text("${_user.Users.value.first.name}",style: TextStyle(fontSize: 16,color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),),
                  //  SizedBox(width: 10,),
                  ],
                ),
              ),
            // SizedBox(height: 20,),
              Container(
                height: 80,
                width: 80,
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(50),
                  image:DecorationImage(image: NetworkImage("$localhostip/${_user.Users.value.first.image}",),fit: BoxFit.cover),

                    boxShadow: [BoxShadow(
                        color: Theme.of(context).secondaryHeaderColor,
                        blurRadius: 3,
                        spreadRadius: 5
                    )]

                ),
                // child: Image.asset("images/2.jpg"),
              ),
              Padding(
                padding: const EdgeInsets.all(2.0),
                child:Obx(() =>  Text("${_user.Users.value.first.storeName}",style: TextStyle(color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),)),
              ),
              Padding(
                padding: const EdgeInsets.all(2.0),
                child: Obx(()=> Text(" ${timeAgo(_user.Users.value.first.createdAt as DateTime)} ",style: TextStyle(color: Theme.of(context).canvasColor,))),
              ),
             /* Container(
                margin: EdgeInsets.symmetric(horizontal: 60,vertical: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                decoration: BoxDecoration(
                  color: fourthColor,

                  boxShadow: [BoxShadow(color: scontryColor,spreadRadius: 2,blurRadius: 5)],
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Obx(() => _user.isLoading.value||_user.Users.value.length==0?Text("0",style: TextStyle(color: thridColor),):
                        Text("${_user.Users.value.first.followers}",style: TextStyle(color: thridColor),),
                        ),

                        Text("المتابعين",style: TextStyle(color: thridColor),),
                      ],
                    ),
                    Column(
                      children: [
                       Obx(() => _user.isLoading.value?Text("0",style: TextStyle(color: thridColor),): Text("${_user.Users.value.first.followed}",style: TextStyle(color: thridColor),)),
                        Text("اتابعهم",style: TextStyle(color: thridColor),),
                      ],
                    ),
                    Column(
                      children: [
                        Obx(() => _user.isLoading.value?Text("0",style: TextStyle(color: thridColor),): Text("${_user.Users.value.first.products}",style: TextStyle(color: thridColor),)),
                        Text(" الاعلانات",style: TextStyle(color: thridColor),),
                      ],
                    )
                  ],
                ),
              ),*/
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){
                      _user.profileIndex.value=0;
                      _pro.getProducts();
                    },
                    child: Container(
                      width: 180,
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: _user.profileIndex.value==1?Theme.of(context).scaffoldBackgroundColor:Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                              color: _user.profileIndex.value==1?Theme.of(context).primaryColor:Theme.of(context).scaffoldBackgroundColor,
                              blurRadius: 1,
                              spreadRadius: 0
                          )]
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(child: Text("الاعلانات",style: TextStyle(color: _user.profileIndex.value==1?Theme.of(context).canvasColor:Theme.of(context).scaffoldBackgroundColor,fontWeight: FontWeight.bold,fontSize: 14),)),
                          SizedBox(width: 5,),
                          Obx(() => _user.isLoading.value?Text("0",style: TextStyle(color: Theme.of(context).scaffoldBackgroundColor),): Text("${_user.Users.value.first.products}",style: TextStyle(color: Theme.of(context).scaffoldBackgroundColor),)),

                        ],
                      ),
                    ),
                  ),
                  /*InkWell(
                    onTap: (){
                      _user.profileIndex.value=1;
                      _user.getUser();
                    },
                    child: Container(
                      width: 100,
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: _user.profileIndex.value==1?fourthColor:primaryColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                              color: _user.profileIndex.value==1?primaryColor:fourthColor,
                              blurRadius: 1,
                              spreadRadius: 0
                          )]
                      ),
                      child: Center(child: Text("اتابعهم",style: TextStyle(color: _user.profileIndex.value==1?thridColor:fourthColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      _user.profileIndex.value=2;
                      _user.getUser();
                    },
                    child:Container(
                      width: 100,
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: _user.profileIndex.value==2?fourthColor:primaryColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                              color: _user.profileIndex.value==2?primaryColor:fourthColor,
                              blurRadius: 1,
                              spreadRadius: 0
                          )]
                      ),
                      child: Center(child: Text("المتابعين",style: TextStyle(color: _user.profileIndex.value==2?thridColor:fourthColor,fontWeight: FontWeight.bold,fontSize: 12),)),
                    ),
                  ),
                  */
                ],
              )),
              //SizedBox(height: 10,),
              Obx(() =>
              _user.profileIndex.value==0?
              Obx(() {
                return _pro.isLoading.value?
                Center(
                  child: CircularProgressIndicator(),
                ):Container(
                  margin:EdgeInsets.symmetric(horizontal: 10) ,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,
                          crossAxisSpacing: 5.0,mainAxisSpacing: 0.0,mainAxisExtent: 265.0),
                      itemCount:_pro.userProducts.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (ctx, index) {

                        return InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => EditeProductScreen(_pro.userProducts.value[index],)));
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
                                    image: _pro.userProducts.value[index].image!.isNotEmpty?DecorationImage(image: NetworkImage("$localhostip/product-image/${_pro.userProducts.value[index].image?.first.image}",),fit: BoxFit.cover):
                                    DecorationImage(image: AssetImage("images/1.jpg")),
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
                                      Text("${_pro.userProducts.value[index].name} ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Theme.of(context).canvasColor),),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("${(_pro.userProducts.value[index].price).split('.').first} ${_pro.userProducts.value[index].currency}",style: TextStyle(fontSize: 8,color: Colors.red,),),
                                          Text("${(_pro.userProducts.value[index].group).split('.').first}",style: TextStyle(fontSize: 8,color: Theme.of(context).primaryColor,),),

                                        ],
                                      ),
                                      Text("${_pro.userProducts.value[index].user?.storeName}  ",style: TextStyle(fontSize: 10,),),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.location_on,size: 12,color: Theme.of(context).primaryColor,),
                                              Text("${_pro.userProducts.value[index].user?.country} - ${_pro.userProducts.value[index].user?.city}",style: TextStyle(fontSize: 8,color: Theme.of(context).primaryColor),),
                                            ],
                                          ),
                                          Text("منذ ${timeAgo(_pro.userProducts.value[index].createdAt)}  ",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold,color: Theme.of(context).primaryColor),),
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
              }):
              _user.profileIndex.value==1?
              Obx(() {
                return _user.isLoading.value?
                Center(
                  child: CircularProgressIndicator(),
                ):Container(
                  margin:EdgeInsets.symmetric(horizontal: 10) ,
                  child: ListView.builder(
                      itemCount:_followersController.following.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        return InkWell(
                          onTap: () {
                            //Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails(2 as ProductsModel)));
                          },
                          child:Container(
                            margin: EdgeInsets.symmetric(vertical: 5,horizontal: 0),
                            padding: EdgeInsets.symmetric(vertical: 0,horizontal: 4),
                            decoration: BoxDecoration(
                                color: fourthColor,
                                borderRadius: BorderRadius.only(topRight: Radius.circular(50),bottomRight: Radius.circular(50),topLeft: Radius.circular(20),bottomLeft: Radius.circular(20)),
                                boxShadow: [BoxShadow(
                                    color: scontryColor,
                                    blurRadius: 7,
                                    spreadRadius: 1
                                )]
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  height: 50,
                                  width: 50,
                                  //padding: EdgeInsets.all(5),
                                  margin: EdgeInsets.symmetric(vertical: 3,horizontal: 3),
                                  decoration: BoxDecoration(
                                      color: Colors.black38,
                                      borderRadius: BorderRadius.circular(50),
                                      image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),
                                      boxShadow: [BoxShadow(
                                          color: scontryColor,
                                          blurRadius: 3,
                                          spreadRadius: 5
                                      )]

                                  ),
                                  // child: Image.asset("images/2.jpg"),
                                ),
                                Container(
                                  width: 160,
                                  color: fourthColor,
                                  // height: 90,
                                  margin: EdgeInsets.symmetric(horizontal: 20),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("${_followersController.following.value[index].storeName}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                      Row(
                                        children: [
                                          Icon(Icons.location_on,size: 10,color: primaryColor,),
                                          Text("${_followersController.following.value[index].country} , ${_followersController.following.value[index].city}",style: TextStyle(fontSize: 8,color:thridColor),),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
                                    await _followersController.followingAndDisFollowing(FollowersModel(id: '1', followedId: _user.Users.value.first.id.toString()));
                                    var element=UsersModel(id: _followersController.following.value[index].id, name: _followersController.following.value[index].name, storeName: _followersController.following.value[index].storeName, email: _followersController.following.value[index].email, phone: _followersController.following.value[index].phone, country: _followersController.following.value[index].country, governorate: _followersController.following.value[index].governorate, city: _followersController.following.value[index].city,
                                    isfollowed:_followersController.following.value[index].isfollowed==true?false:true);
                                    _followersController.following.value.remove(_followersController.following.value[index]);
                                    _followersController.following.insert(index, element);
                                    _followersController.following.refresh();

                                  },
                                  child:Obx(()=> Container(
                                    width: 45,
                                    padding: EdgeInsets.symmetric(horizontal: 5,vertical: 0),
                                    //margin: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: _followersController.following.value[index].isfollowed==true?fourthColor:primaryColor,
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: [BoxShadow(
                                            color: _followersController.following.value[index].isfollowed==true?primaryColor:fourthColor,
                                            blurRadius: 1,
                                            spreadRadius: 0
                                        )]
                                    ),
                                    child: Center(child: Text("${_followersController.following.value[index].isfollowed==true?'الغاء':'تابع'}",style: TextStyle(color:_followersController.following.value[index].isfollowed==true?thridColor:fourthColor,fontWeight: FontWeight.bold,fontSize: 11),)),
                                  )),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                );
              }):
              Obx(() {
                return _user.isLoading.value?
                Center(
                  child: CircularProgressIndicator(),
                ):Container(
                  margin:EdgeInsets.symmetric(horizontal: 10) ,
                  child: ListView.builder(
                      itemCount:_followersController.followers.value.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        return InkWell(
                          onTap: () {
                            //Navigator.push(context, MaterialPageRoute(builder: (context) => ViewDetails(2 as ProductsModel)));
                          },
                          child:Container(
                            margin: EdgeInsets.symmetric(vertical: 5,horizontal: 0),
                            padding: EdgeInsets.symmetric(vertical: 0,horizontal: 4),
                            decoration: BoxDecoration(
                                color: fourthColor,
                                borderRadius: BorderRadius.only(topRight: Radius.circular(50),bottomRight: Radius.circular(50),topLeft: Radius.circular(20),bottomLeft: Radius.circular(20)),
                                boxShadow: [BoxShadow(
                                    color: scontryColor,
                                    blurRadius: 7,
                                    spreadRadius: 1
                                )]
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  height: 50,
                                  width: 50,
                                  //padding: EdgeInsets.all(5),
                                  margin: EdgeInsets.symmetric(vertical: 3,horizontal: 3),
                                  decoration: BoxDecoration(
                                      color: Colors.black38,
                                      borderRadius: BorderRadius.circular(50),
                                      image:DecorationImage(image: AssetImage("images/2.jpg",),fit: BoxFit.cover),
                                      boxShadow: [BoxShadow(
                                          color: scontryColor,
                                          blurRadius: 3,
                                          spreadRadius: 5
                                      )]

                                  ),
                                  // child: Image.asset("images/2.jpg"),
                                ),
                                Container(
                                  width: 160,
                                  // height: 90,
                                  margin: EdgeInsets.symmetric(horizontal: 20),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("${_followersController.followers.value[index].storeName}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                                      Row(
                                        children: [
                                          Icon(Icons.location_on,size: 10,color:primaryColor,),
                                          Text("${_followersController.followers.value[index].country} , ${_followersController.followers.value[index].city}",style: TextStyle(fontSize: 8,color: Colors.black54),),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: ()async{
                                    await _followersController.followingAndDisFollowing(FollowersModel(id: '1', followedId: _user.Users.value.first.id.toString()));
                                    var element=UsersModel(id: _followersController.followers.value[index].id, name: _followersController.followers.value[index].name, storeName: _followersController.followers.value[index].storeName, email: _followersController.followers.value[index].email, phone: _followersController.followers.value[index].phone, country: _followersController.followers.value[index].country, governorate: _followersController.followers.value[index].governorate, city: _followersController.followers.value[index].city,
                                        isfollowed:_followersController.followers.value[index].isfollowed==true?false:true);
                                    _followersController.followers.value.remove(_followersController.followers.value[index]);
                                    _followersController.followers.insert(index, element);
                                    _followersController.followers.refresh();


                                  },
                                  child:Obx(()=> Container(
                                    width: 50,
                                    padding: EdgeInsets.symmetric(horizontal: 0,vertical: 4),
                                    //margin: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: _followersController.followers.value[index].isfollowed==true?fourthColor:primaryColor,
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: [BoxShadow(
                                            color: _followersController.followers.value[index].isfollowed==true?primaryColor:fourthColor,
                                            blurRadius: 1,
                                            spreadRadius: 0
                                        )]
                                    ),
                                    child: Center(child: Text("${_followersController.followers.value[index].isfollowed==true?'الغاء':'تابع'}",style: TextStyle(color: _followersController.followers.value[index].isfollowed==true?thridColor:fourthColor,fontWeight: FontWeight.bold,fontSize: 10),)),
                                  )),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                );
              }),),
              SizedBox(height: 20,)
            ],
          ),
        ),
      ),)
    );
  }
}

