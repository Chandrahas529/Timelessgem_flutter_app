import 'dart:convert';
import 'dart:core';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timelessgem/Models/OrderModel.dart';
import 'package:timelessgem/Pages/ProductPage.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Orderlist extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => OrderListState();
}
class OrderListState extends State<Orderlist>{
  Future<List<Ordermodel>> getOrders() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> orderList = prefs.getStringList('orderList') ?? [];

    if (orderList.isEmpty) {
      throw Exception("No orders found");
    }

    List<Ordermodel> orders = [];

    // Loop through each order ID
    for (var id in orderList) {
      String cleanId = id.replaceAll('"', ''); // remove extra quotes if any
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/orderdetails/$cleanId"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body); // this is List<dynamic>
        orders.addAll(data.map<Ordermodel>((e) => Ordermodel.fromJson(e)).toList());
      } else {
        print("Failed to load order $cleanId: ${response.statusCode}");
      }
    }

    return orders;
  }
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          toolbarHeight: 60,
          automaticallyImplyLeading: false,
          title: Topappbar(),
        ),
        body: SafeArea(
          child: FutureBuilder<List<Ordermodel>>(
            future: getOrders(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }
              final order = snapshot.data!;
              return Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                        color: Colors.white, // ✅ moved here
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            spreadRadius: 2,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            InkWell(
                              onTap: (){
                                //Navigator.push(context, MaterialPageRoute(builder: (context)=>Productpage(id: order[index].id,brand: "Titan",category: "Analog Watch",)));
                              },
                              child: Image.network(
                                "https://m.media-amazon.com/images/I/51isfhvFzUL._SX679_.jpg",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Order ID - ${order[index].id}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  Text(
                                    "Product Id - ${order[index].productId}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  Text(
                                    "Order status - ${order[index].orderStatus}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Paid - ₹ ${order[index].amount}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        "Quantity -  ${order[index].quantity}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text("Name - "+order[index].name,maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 16),),
                            ),
                            Expanded(
                              child: Text("Mobile - "+order[index].mobile.toString(),maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 16),),
                            ),
                          ],
                        ),
                        Text("Date - "+order[index].date,maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16),),
                        Text("Street Address - "+order[index].street,maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16),),
                        Text("City - "+order[index].city+" State - "+order[index].state+" Pincode - "+order[index].pincode.toString(),maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16),),
                      ],
                    ))
                  ],
                ),
              ); // or build your UI with the order data
            },
          )

        )
    );
  }

}