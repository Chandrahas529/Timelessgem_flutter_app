import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/CategoryModel.dart';
import 'package:timelessgem/Pages/FilteredCategoryPage.dart';
import 'package:timelessgem/Pages/WatchCategoriesPage.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Typesofwatchessection extends StatefulWidget{
  @override
  State<Typesofwatchessection> createState() {
    return TypesofwatchessectionState();
  }
}

class TypesofwatchessectionState extends State<Typesofwatchessection>{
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
  Widget build(BuildContext context){
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 20),
        child: Column(
          children: [
            Container(width: double.infinity,child: Text("Types of watches",style: TextStyle(fontSize: 25),)),
            SizedBox(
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
                  return ListView.builder(shrinkWrap: true,itemCount: listOfCategory.length,itemBuilder: (context,index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(40)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            spacing: 10,
                            children: [
                              Image.network(listOfCategory[index].src,height: 250,),
                              Text(listOfCategory[index].categorie,style: TextStyle(color: Colors.white,fontSize: 25),),
                              FilledButton(onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>Filteredcategorypage(category: listOfCategory[index].categorie)));
                              }, child: Text('See all',style: TextStyle(color: Colors.black),),style: FilledButton.styleFrom(backgroundColor: Colors.white))
                            ],
                          ),
                        ),
                      ),
                    );
                  },scrollDirection: Axis.vertical,physics: NeverScrollableScrollPhysics(),
                  );
                },
              ),
            ),
            SizedBox(height: 10,),
            FilledButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Watchcategoriespage()));
            }, child: Text('See more..',style: TextStyle(color: Colors.white),),style: FilledButton.styleFrom(backgroundColor: Colors.black))
          ],
        ),
      ),
    );
  }
}