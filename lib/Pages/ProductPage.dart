import 'dart:convert';

import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Pages/BuyPage.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Productpage extends StatefulWidget{
  final String id;
  final String category;
  final String brand;
  Productpage({super.key,required this.id, required this.brand, required this.category});
  @override
  State<Productpage> createState() => ProductpageState();
}

class ProductpageState extends State<Productpage> {
  final ValueNotifier<int> index = ValueNotifier(0);
  Future <List<ProductModel>> getProduct(String id) async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/getproductdata/${id}"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load offers");
    }
  }
  @override
  Widget build(BuildContext context) {
  final String id = widget.id;
  return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        toolbarHeight: 60,
        automaticallyImplyLeading: false,
        title: Topappbar(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FutureBuilder(
              future: getProduct(id),
            builder: (context,snapshot){
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Container(height: double.infinity,child: Center(child: CircularProgressIndicator(),));
                }
                if(snapshot.hasError){
                  return Center(child: Text(snapshot.error.toString()),);
                }
                final product = snapshot.data!;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0,vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      ValueListenableBuilder<int>( valueListenable: index,
                        builder: (_,index,_) {
                          return Container(
                            width: double.infinity,
                            child: Image.network(product[0].images[index].src));
                        }
                      ),
                      Container(
                        width: double.infinity,
                        height: 100,
                        child:
                          ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: AlwaysScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: product[0].images.length,
                              itemBuilder: (context,count){
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                onTap: (){
                                  index.value = count;
                                },
                                child: Container(
                                    decoration: BoxDecoration(
                                      border:Border.all(width: 1,color: Colors.grey)
                                    ),
                                    child: Image.network(product[0].images[count].src,fit: BoxFit.cover,height: 60,width: 80,),
                                  ),
                              )
                            );
                          })
                      ),
                      Text("${product[0].brand}",style: TextStyle(color: Colors.blue,fontSize: 18,fontWeight: FontWeight.w600),),
                      Text("${product[0].description}",style: TextStyle(fontSize: 21,height: 1.3),),
                      Row(
                        spacing: 10,
                        children: [
                          Text("₹ ${product[0].discountPrice}",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w600),),
                          Text("₹ ${product[0].price}",style: TextStyle(fontSize: 16,color: Color(0xff979797),decoration: TextDecoration.lineThrough),),
                          Text("${product[0].discount}% off",style: TextStyle(fontSize: 18,color: Color(0xff5cba89)),)
                        ],
                      ),
                      Text("Availability Status - ${product[0].availability}",style: TextStyle(fontSize: 18),),
                      Text("Model Number - ${product[0].modelNumber}",style: TextStyle(fontSize: 18),),
                      if(product[0].specification.length > 0)?Text("Product Details",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),),
                      Container(
                          child:
                            Column(
                              children:
                                List.generate(
                                    product[0].specification.length,
                                  (i) => Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(child: Text("${product[0].specification[i].speciality}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),maxLines: 3,)),
                                        Expanded(child: Text("${product[0].specification[i].value}",style: TextStyle(fontSize: 20),maxLines: 3,)),
                                      ],
                                    ),
                                  )
                                ),
                            )
                        ),
                      Text("Free Delivery all over India",style: TextStyle(fontSize: 18),),
                      Text("Product will be delivery within week.",style: TextStyle(fontSize: 18),),
                      Text("Return Policy: 30-day return policy.",style: TextStyle(fontSize: 18),),
                      FilledButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Buypage(id: product[0].id)));
                      },style: FilledButton.styleFrom(backgroundColor: Colors.orange,shape: RoundedRectangleBorder()), child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text("Buy Now",style: TextStyle(color: Colors.black,fontSize: 18),),
                      ))
                    ],
                  ),
                );
            },),
              RelatedProducts(brand: widget.brand,category: widget.category,)
            ]
            ),
        ),
      ),
      );
  }

}
class RelatedProducts extends StatefulWidget{
  final String brand;
  final String category;
  RelatedProducts({super.key,required this.brand, required this.category});
  @override
  State<RelatedProducts> createState()=> RelatedProductsState();
}
class RelatedProductsState extends State<RelatedProducts>{
  Future <List<ProductModel>> getRelatedProducts(String category,String brand) async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/relatedproducts?categorie=${category}&brand=${brand}"));
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>ProductModel.fromJsom(e)).toList();
    }else{
      throw Exception("Failed to load related data");
    }
  }
  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Related Products",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w600),),
          FutureBuilder<List<ProductModel>>(
            future: getRelatedProducts(widget.category, widget.brand),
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
                            ),),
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
    );
  }
}