
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controllers/Others.dart';
darkcontroller dark=Get.put(darkcontroller());
ThemeData themeData=ThemeData();

bool mode=themeData.applyElevationOverlayColor;

Color primaryColor=mode? Color(0xFF46F8D2)
                        :Color(0xFF004D40) ;
Color scontryColor=mode? Color(0xFF022D4F)
                        :Color(0xFFB2DFDB) ;
Color thridColor=mode?Color(0xFFFFFFFF)
                      :Color(0xFF000000) ;
Color fourthColor=mode?Color(0xFF011627)
                       :Color(0xFFFFFFFF) ;


/*
Color primaryColor = dark.primaryColor;
Color scontryColor = dark.secondaryColor;
Color thridColor = dark.thirdColor;
Color fourthColor = dark.fourthColor;

*/