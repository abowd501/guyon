

import 'package:flutter/material.dart';
import 'package:guyon/containt/AppColors.dart';

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        children: [
           Container(
             padding: EdgeInsets.only(top: 30,bottom: 10),
             decoration: BoxDecoration(
               color: primaryColor,
               borderRadius: BorderRadius.circular(20),
             ),
             child: SafeArea(
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   SizedBox(),
                   Text("الاشعارات",style: TextStyle(fontSize: 25,color: Colors.white),),
                   Padding(
                     padding: const EdgeInsets.only(right: 10),
                     child: Icon(Icons.arrow_forward,color: Colors.white,size: 30,),
                   )
                 ],
               ),
             ),
           )
        ],
      ),
    );
  }
}
