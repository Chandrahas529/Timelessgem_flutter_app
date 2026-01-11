import 'dart:convert';

import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Models/SponsarsModel.dart';
import 'package:timelessgem/Pages/ProductPage.dart';
import 'package:timelessgem/Pages/SearchResults.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Searchscreen extends StatefulWidget{
  const Searchscreen({super.key});
  @override
  State<Searchscreen> createState() => _SearchscreenState();
}
class _SearchscreenState extends State<Searchscreen>{
  var _controller = TextEditingController();
  Future <List<Sponsarsmodel>> getSponsors() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/sponsoruser"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>Sponsarsmodel.fromJson(e)).toList();
    }else{
      throw Exception("Failed to load sponsors");
    }
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Color(0xfff3f3f3),
            padding: EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Search...",
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 16,
                ),
                suffixIcon: Container(
                  decoration: BoxDecoration(
                    color: Color(0xffff4500),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.search, color: Colors.white), // icon color
                    onPressed: () {
                      var query = _controller.text.toString();
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Searchresults(query:query)));
                    },
                  ),
                ),
              ),
            )
          ),
          Container(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Sponsored by",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500),),
                SizedBox(height: 20,),
                Center(
                  child: FutureBuilder(
                      future: getSponsors(),
                      builder: (context,snapshot){
                        if(snapshot.connectionState == ConnectionState.waiting){
                          return Center(child: CircularProgressIndicator(),);
                        }
                        if(snapshot.hasError){
                          return Center(child: Text(snapshot.error.toString()),);
                        }
                        final sponsors = snapshot.data!;
                        return Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          alignment: WrapAlignment.center,
                          children: sponsors.map((sponsor){
                            return InkWell(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>Searchresults(query: sponsor.brand)));
                              },
                              child: Container(
                                width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(width: 1,color: Color(0xffe9e9e9))
                                  ),
                                  child: Image.network(sponsor.src,height: 90,width: 90,fit: BoxFit.contain,)
                              ),
                            );
                          }).toList(),
                        );
                      }),
                ),
              ],
            ),
          ),
          Container(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Center(child: Text("All Products",style: TextStyle(fontSize: 25),)),
                  AllProductList()
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class AllProductList extends StatefulWidget {
  @override
    State<AllProductList> createState() => AllProductListState();
}
class AllProductListState extends State<AllProductList>{
  Future <List<ProductModel>> getAllProducts() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/moreproducts"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load offers");
    }
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ProductModel>>(
      future: getAllProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        final list = snapshot.data ?? [];
        final displayedOffers = list.take(6).toList();
        return Wrap(
          spacing: 16,          // Horizontal gap between cards
          runSpacing: 16,       // Vertical gap between rows
          alignment: WrapAlignment.start,
          children: displayedOffers.map((product) {
            return InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Productpage(id: product.id,category: product.categorie,brand: product.brand,)));
              },
              child: SizedBox(
                width: (MediaQuery.of(context).size.width - 40 - 16) / 2,  // ~50% width (accounting for padding + spacing)
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                  child: Stack(
                  children: [
                    Image.network(
                    product.images[0].src,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                            border: DashedBorder(
                              color: Colors.white,
                              width: 2.0,
                              dashLength: 6.0,
                              dashGap: 6.0,
                            )
                        ),
                        child: Center(child: Text("${product.discount}%\noff",style: TextStyle(color: Colors.white),)),
                      ),
                    ),
                    ]),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.brand,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        product.name,
                        style: const TextStyle(fontSize: 16),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "₹${product.price}",
                        style: const TextStyle(
                          fontSize: 20,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        "₹${product.discountPrice}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

}