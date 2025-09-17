import 'package:flutter/material.dart';
import 'package:tourism_app/pages/category_page/data/category_data.dart';
import 'package:tourism_app/utils/app_colors.dart';
import 'package:tourism_app/utils/app_font.dart';
import 'package:tourism_app/utils/app_specer.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade200,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text("Category Page",style: AppFont.boldFont(color: AppColors.whiteColor,fontSize: 20),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              AppSpecer.upDownSpecer(20),
              ...categoryData.map((e) => categoryItem(color: e["color"], name: e["name"]),),
              
            ],
          ),
        ),
      )
    );
  }

  Widget categoryItem({required Color color,required String name}) {
    return InkWell(
      onTap: (){
        Navigator.pushNamed(context, "/subCategoryPage",arguments: name);
        
      },
      child: Container(
                margin: EdgeInsets.only(bottom: 25),
                height: 75,
                width: double.infinity,
                // color: Colors.white,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.whiteColor,width: 3),
                  color: color,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(85),topRight: Radius.circular(85))
                ),
                child: Center(
                  child: Text(name,style: AppFont.boldFont(color: AppColors.whiteColor,fontSize: 20),),
                ),
              ),
    );
  }
}