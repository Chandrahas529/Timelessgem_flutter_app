import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/CategoryModel.dart';
import 'package:timelessgem/Pages/FilteredCategoryPage.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Watchcategoriespage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => WatchcategoriespageState();
}
class WatchcategoriespageState extends State<Watchcategoriespage>{
  Future <List<Categorymodel>> getCategory() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/categorylist"));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Categorymodel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load category');
    }
  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       backgroundColor: Colors.black,
       toolbarHeight: 60,
       automaticallyImplyLeading: false,
       title: Topappbar()
   ),
    body: SafeArea(
      child: SingleChildScrollView(
        child: FutureBuilder<List<Categorymodel>>(
            future: getCategory(),
             builder: (context,snapshot){
         if (snapshot.connectionState == ConnectionState.waiting) {
           return const Center(child: CircularProgressIndicator());
         }

         if (snapshot.hasError) {
           return Center(child: Text(snapshot.error.toString()));
         }
         final listOfCategory = snapshot.data!;
           return Padding(
             padding: const EdgeInsets.all(20),
             child: Wrap(
               spacing: 20,
               runSpacing: 20,
               alignment: WrapAlignment.start,
               children: listOfCategory.map((product){
                 return Container(
                   width: (MediaQuery.of(context).size.width - 40 -16 - 10) / 2,
                     decoration: BoxDecoration(
                         color: Colors.black,
                         borderRadius: BorderRadius.circular(40)
                     ),
                     child: Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: Column(
                         spacing: 10,
                         children: [
                           Image.network(product.src,height: 120,width: double.infinity,fit: BoxFit.contain,),
                           Center(child: Text(product.categorie,style: TextStyle(color: Colors.white,fontSize: 16),)),
                           FilledButton(onPressed: (){
                             Navigator.push(context, MaterialPageRoute(builder: (context)=>Filteredcategorypage(category: product.categorie)));
                           },  style: FilledButton.styleFrom(
                             backgroundColor: Colors.white,
                             padding: EdgeInsets.symmetric(horizontal: 15,vertical: 1), // 👈 removes all default padding
                             minimumSize: Size.zero,   // 👈 prevents min size constraint
                             tapTargetSize: MaterialTapTargetSize.shrinkWrap, // 👈 optional
                           ),
                               child: Text('See all',style: TextStyle(color: Colors.black),),)
                         ],
                       ),
                     ));
               }).toList()
             ),
           );
             },
           ),
      ),
   )
   );
  }
}