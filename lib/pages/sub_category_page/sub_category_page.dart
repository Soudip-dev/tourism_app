import 'package:flutter/material.dart';
import 'package:tourism_app/pages/sub_category_page/data/sub_category.dart';
import 'package:tourism_app/utils/app_colors.dart';

class SubCategoryPage extends StatefulWidget {
  const SubCategoryPage({super.key});

  @override
  State<SubCategoryPage> createState() => _SubCategoryPageState();
}

class _SubCategoryPageState extends State<SubCategoryPage> {


  




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${ModalRoute.of(context)?.settings.arguments} Name"),
        centerTitle: true,
        backgroundColor: AppColors.primaryColor
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        color: Colors.white,
        height: double.infinity,
        width: double.infinity,
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1 ,
          
          mainAxisSpacing: 10,
          mainAxisExtent:280
          
          ), 
          itemCount:ModalRoute.of(context)?.settings.arguments == "Places" ? placeSubCategoryData.length :
          ModalRoute.of(context)?.settings.arguments == "Food" ? foodSubCategoryData.length :  
          ModalRoute.of(context)?.settings.arguments == "Drinks" ?  drinkSubCategoryData.length : templeSubCategoryData.length, 
          itemBuilder: (context, index) {
          return Stack(
            children: [
              
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  // color: Colors.red,
                  image: DecorationImage(image: NetworkImage(
                    
                    
                    
                    ModalRoute.of(context)?.settings.arguments == "Places" ?placeSubCategoryData[index]["img"] 
                    : ModalRoute.of(context)?.settings.arguments == "Food" ? foodSubCategoryData[index]["img"]
                    : ModalRoute.of(context)?.settings.arguments == "Drinks" ? drinkSubCategoryData[index]["img"]
                    : templeSubCategoryData[index]["img"]
                    
                    ),fit: BoxFit.fill)
                ),
              ),
              Positioned(
                bottom: 10,
                left: 0,
                // right: 150,
                child: Container(

                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.black38,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Text( ModalRoute.of(context)?.settings.arguments == "Places" ?placeSubCategoryData[index]["name"] 
                  :  ModalRoute.of(context)?.settings.arguments == "Food" ? foodSubCategoryData[index]["name"] 
                  :  ModalRoute.of(context)?.settings.arguments == "Drinks" ? drinkSubCategoryData[index]["name"] : templeSubCategoryData[index]["name"]
                  ,style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold),))),
            ],
          );
        },)
      ),
    );
  }
}