import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Pages/ProductPage.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Searchresults extends StatefulWidget{
  final String query;
  const Searchresults({super.key,required this.query});
  @override
  State<Searchresults> createState() => SearchresultsState();
}
class SearchresultsState extends State<Searchresults>{
  TextEditingController _controller = TextEditingController();
  Future <List<ProductModel>> getResults(String query) async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/search?searched=${query}"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load data.");
    }
  }
  @override
  Widget build(BuildContext context){
    final query = widget.query;
    _controller.text = query;
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.black,
          toolbarHeight: 60,
          automaticallyImplyLeading: false,
          title: Topappbar()
      ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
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
                FutureBuilder<List<ProductModel>>(
                  future: getResults(query),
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
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      product.images[0].src,
                                      height: 160,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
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
              ],
            ),
          ),
        ),
    );
  }
}