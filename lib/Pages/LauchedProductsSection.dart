import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Pages/NewLaunchPage.dart';
import 'package:timelessgem/Pages/ProductPage.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Lauchedproducts extends StatefulWidget{
  @override
  State<Lauchedproducts> createState() => LauchedproductsState();
}

class LauchedproductsState extends State<Lauchedproducts>{
  Future <List<ProductModel>> getProducts() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/launched"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load products");
    }
  }

  @override
  Widget build(BuildContext context){
    return Column(
      children: [
        Text("Our Newly launched Watches",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),),
        SizedBox(height: 10,),
        SizedBox(
          child: FutureBuilder<List<ProductModel>>(
            future: getProducts(), builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }
              final listOfProducts = snapshot.data;
            return ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.black,
                    borderRadius: BorderRadius.circular(40.0)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      spacing: 8,
                      children: [
                        Image.network(height: 180,"${listOfProducts[index].images[0].src}"),
                        Text(listOfProducts[index].name,style: TextStyle(color: Colors.white,fontSize: 23),),
                        Text(listOfProducts[index].description,style: TextStyle(fontSize: 18,color: Colors.white70,),),
                        FilledButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Productpage(id: listOfProducts[index].id,category: listOfProducts[index].categorie,brand: listOfProducts[index].brand,)));
                        }, child: Text("Know more",style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.w900),),style: FilledButton.styleFrom(backgroundColor: Colors.white),)
                      ],
                    ),
                  ),
                ),
              );}
            );}
          ),
        ),
        SizedBox(height: 20,),
        FilledButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> Newlaunchpage()));
        }, child: Text("See more..",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w900),),style: FilledButton.styleFrom(backgroundColor: Colors.black),)
      ],
    );
  }
}