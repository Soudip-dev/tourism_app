import 'package:flutter/material.dart';
import 'package:tourism_app/page_route/app_page_route.dart';
import 'package:tourism_app/pages/category_page/category_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData( colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      // initialRoute: AppPageRoute.categoryPage,
      routes: AppPageRoute.mRoutes,
      // home: CategoryPage(),
    );
  }
}