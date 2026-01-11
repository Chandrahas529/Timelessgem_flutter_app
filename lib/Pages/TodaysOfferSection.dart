import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Pages/ProductPage.dart';
import 'package:timelessgem/Pages/TodaysOfferPage.dart';
import 'package:timelessgem/core/ApiConfig.dart';
import 'package:dashed_border/dashed_border.dart';
class Todaysoffersection extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return TodaysoffersectionState();
  }

}

class TodaysoffersectionState extends State<Todaysoffersection>{
  Future <List<ProductModel>> getOffers() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/getoffersuser"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load offers");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's offers",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          FutureBuilder<List<ProductModel>>(
            future: getOffers(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }

              final list = snapshot.data ?? [];
              if (list.isEmpty) {
                return const Center(child: Text("No offers today"));
              }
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
                              borderRadius: BorderRadius.circular(12),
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
                                ]
                              ),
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
          ),

          const SizedBox(height: 20),
          Center(
            child: FilledButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Todaysofferpage()));
              },
              style: FilledButton.styleFrom(backgroundColor: Colors.black),
              child: const Text(
                'See more..',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: 20,)
        ],
      ),
    );
  }

}