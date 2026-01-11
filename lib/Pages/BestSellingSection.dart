import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Pages/ProductPage.dart';
import 'package:timelessgem/core/ApiConfig.dart';
class Bestsellingsection extends StatefulWidget{
  @override
  State<Bestsellingsection> createState() => BestsellingsectionState();
}
class BestsellingsectionState extends State<Bestsellingsection>{
  final ValueNotifier<int> setIndex = ValueNotifier(0);
  Future <List<ProductModel>> getBestSellingProducts() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/getbest"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load products");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 10,
        children: [
          Text("Best Selling",style: TextStyle(fontSize: 25),),
          FutureBuilder(
              future: getBestSellingProducts(),
              builder: (context,snapshot){
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator(),);
                }if(snapshot.hasError){
                  return Center(child: Text(snapshot.error.toString()),);
                }
                final list = snapshot.data!;
                return Column(
                  spacing: 20,
                  children: [
                    ValueListenableBuilder<int>(valueListenable: setIndex, builder: (_,index,_){
                      return Column(
                        children: [
                          Image.network("${list[index].images[0].src}",height: 200,),
                          Container(width: double.infinity,child: Text(list[index].brand,style: TextStyle(fontSize: 22),)),
                          Text(style: TextStyle(fontSize: 18),list[index].description),
                          Container(width: double.infinity,child: Text("Price ₹${list[index].discountPrice.toString()}",style: TextStyle(fontSize: 22),)),
                          FilledButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => Productpage(id: list[index].id,category: list[index].categorie,brand: list[index].brand,)));
                          },style: FilledButton.styleFrom(backgroundColor: Colors.black,padding: EdgeInsets.symmetric(horizontal: 70,vertical: 0)), child: Text("Buy now",style: TextStyle(color: Colors.white,fontSize: 20),)),
                        ],
                      );
                    }),
                    ListOfBestSellingProducts(watchlist: list,setIndex: setIndex)
                  ],
                );
              })
        ],
      ),
    );
  }
}

class ListOfBestSellingProducts extends StatelessWidget{
  final List<ProductModel> watchlist;
  final ValueNotifier<int?> setIndex;
  const ListOfBestSellingProducts({super.key,required this.watchlist,required this.setIndex});
  @override
  Widget build(BuildContext context){
    return Container(
      child: SizedBox(
        height: 150,
        child: ListView.builder(scrollDirection: Axis.horizontal,itemBuilder: (context, index) {
          return Container(
            width: 150,
            child: InkWell(onTap: ()=> {setIndex.value = index},child: Image.network(watchlist[index].images[0].src,height: 100,fit: BoxFit.fitHeight,)),
          );
        },itemCount: watchlist.length,),
      ),
    );
  }
}