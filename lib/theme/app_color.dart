import 'dart:math' as math;

import 'package:flutter/material.dart';

class AppColor{
  static Color Primary= const Color(0xFF0D78F2);
  static Color Primary2= const Color(0xFFF7ECDF);
  static Color Primary_Lite= const Color(0xFFECEDF1);
  static Color Card_Shadow=Color(0xFF858585).withOpacity(0.2);
  static Color Shadow_Color=Color(0xFFA2A2A2);
  static Color Primary_Accent=Color(int.parse('#002b83'.substring(1, 7), radix: 16) + 0xFF19110E);
  static Color Background= const Color(0xFFFAFAFA);
  static Color Background2= const Color(0xFFF2E9D8);

  static Color Highlite_Text_Color=Color(int.parse('#FFFFFF'.substring(1, 7), radix: 16) + 0xFF19110E);
  //static Color Text_Color= const Color(0xFF404040);
  static Color Text_Color= const Color(0xFF19110E);
  static Color Text_Color2= const Color(0xFF432214);
  static Color Icon_Color= const Color(0xFF19110E);
  static Color Button_Color= const Color(0xFF19110E);
  static Color Button_Color2= const Color(0xFF19110E);
  static Color Button_Color3= const Color(0xFF432214);
  static Color TextField_Error_Color=Color(int.parse('#FCDDDD'.substring(1, 7), radix: 16) + 0xFF19110E);

  static Color Button_Disable_Color=Color(0xFFEFEFEF);
  static Color Expended_Color=Color(0xFF4E4E4E);
  static Color Logout_Color=Color(0xFFFD4D51);

  static Color DropDown=Color(int.parse('#EAECEF'.substring(1, 7), radix: 16) + 0xFF19110E);
  static Color Curve_Color=Color(int.parse('#FFFFFF'.substring(1, 7), radix: 16) + 0xFF19110E);

  static Color White=Colors.white;
  static Color Very_Dark= const Color(0xFF1A1A1A);
  static Color Grey= const Color(0xFF9C9CA6);
  static Color Divider_Color= const Color(0xFFE5E5EA);
  static Color TextFieldBackground= const Color(0xFFF5F5F5);
  static Color Grey1= const Color(0xFF333333);
  static Color Grey2= const Color(0xFF4F4F4F);
  static Color Grey6= const Color(0xFFF2F2F2);
  static Color Grey3= const Color(0xFF828282);
  static Color Grey4= const Color(0xFFF5F5F5);
  static Color Grey30= const Color(0xFF303030);
  static Color Grey_Med= const Color(0xFFc4c4c4);
  static Color Grey_Lite= const Color(0xFFF6F6F6);
  static Color Rating_Color= const Color(0xFFFFD54F);
  static Color Tick_Color= const Color(0xFFD1D1D6);
  static Color Conform_Info_Box_Color= const Color(0xFFE5E5EA);
  static Color Note_Color= const Color(0xFFD98645);
  static Color Alert_Color= const Color(0xFFF6CFCF);
  static Color Calendar_Bar_Date= const Color(0xFFE1E1E1);
  static Color Calendar_Bar_Text= const Color(0xFFA8A8A8);

  static Color Green= const Color(0xFF009247);
  static Color Green2= const Color(0xFF2ED158);
  static Color Green_lite= const Color(0xFF22EA96);
  static Color Yellow= const Color(0xFFFFB950);
  static Color Red= const Color(0xFFFE443A);

  static Color TextFieldBorder= const Color(0xFF434343);
  static Color Border= const Color(0xFF432214);

  static Color Blue= const Color(0xff42A2FB);

  static const List<List<Color>> gradientColorsCombination = [
    [Color(0xffFBAC55),Color(0xFFF7776C)],
    [Color(0xff4FFDF9),Color(0xFF75BCFF)],
    [Color(0xffB5F664),Color(0xFF3BBB4D)],
    [Color(0xffD4A2FD),Color(0xFF7AA5F8)],
    [Color(0xffF6F279),Color(0xFFDDB36D)],
    [Color(0xffFF678A),Color(0xFFA06EA3)],
    [Color(0xffffafbd),Color(0xFFffc3a0)],
    [Color(0xff2193b0),Color(0xFF6dd5ed)],
    [Color(0xffcc2b5e),Color(0xFF753a88)],
    [Color(0xffee9ca7),Color(0xFFffdde1)],
    [Color(0xff42275a),Color(0xFF734b6d)],
    [Color(0xffbdc3c7),Color(0xFF2c3e50)],
    [Color(0xffde6262),Color(0xFFffb88c)],
    [Color(0xff06beb6),Color(0xFF48b1bf)],
    [Color(0xffeb3349),Color(0xFFf45c43)],
    [Color(0xffdd5e89),Color(0xFFf7bb97)],
    [Color(0xff56ab2f),Color(0xFFa8e063)],
    [Color(0xff614385),Color(0xFF516395)],
    [Color(0xffeecda3),Color(0xFFef629f)],
    [Color(0xff02aab0),Color(0xFF00cdac)],
    [Color(0xffd66d75),Color(0xFFe29587)],
    [Color(0xff000428),Color(0xFF004e92)],
    [Color(0xffddd6f3),Color(0xFFfaaca8)],
    [Color(0xff7b4397),Color(0xFFdc2430)],
    [Color(0xff43cea2),Color(0xFF185a9d)],
    [Color(0xffba5370),Color(0xFFf4e2d8)]
  ];


  static getColorFromColorCode(String code){
    return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
  }
  static getColorCodeFromColor(Color color){
    return '#${color.value.toRadixString(16)}';
  }

  static Color getGenerateColor(){
    return Color((math.Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0);
  }
}