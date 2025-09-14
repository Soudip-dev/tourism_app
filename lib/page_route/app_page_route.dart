import 'package:flutter/material.dart';
import 'package:tourism_app/pages/category_page/category_page.dart';

class AppPageRoute {
  static const String categoryPage = "/";

  
    static Map<String, WidgetBuilder> mRoutes = {
    categoryPage : (_) => CategoryPage(),
    
  };
}