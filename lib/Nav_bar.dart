import 'dart:io';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:guyon/Account.dart';
import 'package:guyon/Screen/Ads.dart';
import 'package:guyon/Screen/Favorites.dart';
import 'package:guyon/Screen/Home.dart';
import 'package:guyon/Screen/Myaccount.dart';
import 'package:guyon/Screen/SearchScreen.dart';
import 'package:guyon/containt/AppColors.dart';
import '../main.dart';
import 'Screen/ProductsScreen.dart';


class Nav_bar extends StatefulWidget {
  @override
  State<Nav_bar> createState() => _Nav_barState();
}

class _Nav_barState extends State<Nav_bar> {
  int _selectIndex=0;
  final _screen=[
    //home screen
    Homescreen(),
    SearchScreaan(),
    AdsScreen(),
    Favorites(),
    MyaccountScreen(),
   Container()
    //schedule screen
   // Apartment(),
    // messages screen
    //Vehical(),
  ];

@override

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          extendBody: true,
          body: _screen[_selectIndex],
          bottomNavigationBar: CurvedNavigationBar(
            color:Theme.of(context).scaffoldBackgroundColor,
            backgroundColor: Colors.transparent,
           height: 65,
           buttonBackgroundColor:Theme.of(context).primaryColor,
            onTap: (index){
              setState((){
                _selectIndex=index;
              });},
            items: [
              Icon(Icons.home,color: _selectIndex==0?Theme.of(context).scaffoldBackgroundColor: Theme.of(context).primaryColor,size: 30,),
              Icon(Icons.search,color: _selectIndex==1?Theme.of(context).scaffoldBackgroundColor: Theme.of(context).primaryColor,size: 30,),
              Icon(_selectIndex==2?Icons.add:Icons.add_circle,color: _selectIndex==2?Theme.of(context).scaffoldBackgroundColor: Theme.of(context).primaryColor,size:_selectIndex==2?30: 50,),
              Icon(Icons.bookmark_border,color: _selectIndex==3?Theme.of(context).scaffoldBackgroundColor: Theme.of(context).primaryColor,size: 30,),
              Icon(Icons.person,color: _selectIndex==4?Theme.of(context).scaffoldBackgroundColor: Theme.of(context).primaryColor,size: 30,),
            ],
           // color: Colors.white,
          ),
        ),
      ),
    ) ;
  }



}

