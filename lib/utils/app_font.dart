import 'package:flutter/material.dart';


class AppFont {
 static  TextStyle normalFont({
  Color color = Colors.black, 
  double fontSize = 14, 
  FontWeight fontWeight = FontWeight.normal, 
  TextOverflow overflow = TextOverflow.ellipsis
  }) => TextStyle(color: color, fontSize: fontSize, fontWeight: fontWeight,overflow:overflow ); 


  static  TextStyle boldFont({
  Color color = Colors.black, 
  double fontSize = 14, 
  FontWeight fontWeight = FontWeight.bold, 
  TextOverflow overflow = TextOverflow.ellipsis
  }) => TextStyle(color: color, fontSize: fontSize, fontWeight: fontWeight,overflow:overflow ); 


  

}