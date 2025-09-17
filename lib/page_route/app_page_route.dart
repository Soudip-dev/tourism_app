import 'package:flutter/material.dart';
import 'package:tourism_app/pages/category_page/category_page.dart';
import 'package:tourism_app/pages/sub_category_page/sub_category_page.dart';

class AppPageRoute {
  static const String categoryPage = "/";
  static const String subCategoryPage = "/subCategoryPage";



  
    static Map<String, WidgetBuilder> mRoutes = {
    categoryPage : (_) => CategoryPage(),
    subCategoryPage : (_) => SubCategoryPage(),
    
  };
}