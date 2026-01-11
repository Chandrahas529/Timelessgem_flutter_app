import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timelessgem/Models/ProductModel.dart';
import 'package:timelessgem/Providers/MenuIndexProvider.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';
import 'package:timelessgem/core/ApiConfig.dart';

class Buypage extends StatefulWidget{
  final String id;
  Buypage({super.key,required this.id});
  @override
  State<Buypage> createState() => BuypageState();
}

class BuypageState extends State<Buypage> {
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
      body: 
      SafeArea(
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
                                    height: 250,
                                    child: Image.network(product[0].images[index].src));
                              }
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
                          Text("Free Delivery all over India",style: TextStyle(fontSize: 18),),
                          Text("Product will be delivery within week.",style: TextStyle(fontSize: 18),),
                          Text("Return Policy: 30-day return policy.",style: TextStyle(fontSize: 18),),
                          BillSection(id:id, brand: product[0].brand, model: product[0].modelNumber, price: product[0].discountPrice, watchType: product[0].categorie,)
                        ],
                      ),
                    );
                  },),
              ]
          ),
        ),
      ),
    );
  }
}

class BillSection extends StatefulWidget{
  final String id;
  final String brand;
  final String model;
  final int price;
  final String watchType;
  BillSection({super.key,required this.id, required this.brand, required this.model, required this.price, required this.watchType});
  @override
  State<StatefulWidget> createState() => BillSectionState();
}
class BillSectionState extends State<BillSection>{
  ValueNotifier<int?> quantityController = ValueNotifier(1);
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final data = widget;
    Future <void> placeOrder(String name,int mobile, String state, String district, int pincode, String city, String address, int quantity, String productId ,int amount) async {
      DateTime date = DateTime.now();
      var order = jsonEncode({
        "name": nameController.text,
        "mobile": int.parse(mobileController.text),
        "state": stateController.text,
        "district": districtController.text,
        "pincode": int.parse(pincodeController.text),
        "city": cityController.text,
        "street": addressController.text,
        "date": date.toIso8601String(),
        "quantity": quantityController.value,
        "productId": data.id,
        "orderStatus": "Pending",
        "seenByAdmin": false,
        "amount":amount
      });
      print(amount);
      final response = await http.post(Uri.parse("${ApiConfig.baseUrl}/order"),headers: {"Content-Type":"application/json"},body: (order));
      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        List<String> orderList = prefs.getStringList('orderList') ?? [];
        orderList.add(response.body);
        await prefs.setStringList('orderList', orderList);
        setState(() {
          Provider.of<Menuindexprovider>(context,listen: false).setIndex(1);
        });
      } else {
        print('Error: ${response.statusCode}');
      }
    }
   return Container(
       child: Column(
         spacing: 10,
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           TextField(
             controller: nameController,
             decoration: InputDecoration(
                 labelText: "Name",
                 hintText: "Name",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
           TextField(
             controller: mobileController,
             keyboardType: TextInputType.number,
             decoration: InputDecoration(
                 labelText: "Mobile",
                 hintText: "Mobile",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
           Text("Address",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),),
           TextField(
             controller: stateController,
             decoration: InputDecoration(
                 labelText: "State",
                 hintText: "State",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
           TextField(
             controller: districtController,
             decoration: InputDecoration(
                 labelText: "District",
                 hintText: "District",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
           TextField(
             controller: pincodeController,
             keyboardType: TextInputType.number,
             decoration: InputDecoration(
                 labelText: "Pincode",
                 hintText: "Pincode",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
           TextField(
             controller: cityController,
             decoration: InputDecoration(
                 labelText: "City/Village",
                 hintText: "City/Village",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
           TextField(
             controller: addressController,
             decoration: InputDecoration(
                 labelText: "Street Address",
                 hintText: "Street Address",
                 border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5
                  )
             ),
           ),
            Row(
              spacing: 10,
              children: [
                Text("Quantity",style: TextStyle(fontSize: 20),),
                IconButton(onPressed: (){
                  var quant = quantityController.value!;
                  if(quant > 1){
                    quantityController.value = quant - 1;
                  }
                },style: IconButton.styleFrom(backgroundColor: Colors.black), icon: Icon(Icons.remove,color: Colors.white,)),
                ValueListenableBuilder<int?>(valueListenable: quantityController,builder: (context,quantity,_) {
                  return Text(quantity.toString(),style: TextStyle(fontSize: 23,fontWeight: FontWeight.w500),);
                }),
                IconButton(onPressed: (){
                  var quant = quantityController.value!;
                  if(quant < 10){
                  quantityController.value = quant + 1;
                  }
                },style: IconButton.styleFrom(backgroundColor: Colors.black), icon: Icon(Icons.add,color: Colors.white,))
                ],
                ),
           Container(
             child: Column(
               spacing: 10,
               children: [
                 Container(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),color: Colors.blue,width: double.infinity,child: Center(child: Text("Order Summary",style: TextStyle(fontSize: 20,color: Colors.white),))),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Brand",style: TextStyle(fontSize: 20),)),
                     Expanded(child: Text(data.brand,style: TextStyle(fontSize: 20),))
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Model",style: TextStyle(fontSize: 20),)),
                     Expanded(child: Text(data.model,style: TextStyle(fontSize: 20),))
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Watch Type",style: TextStyle(fontSize: 20),)),
                     Expanded(child: Text(data.watchType,style: TextStyle(fontSize: 20),))
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Price",style: TextStyle(fontSize: 20),)),
                     Expanded(child: Text("₹ ${data.price}",style: TextStyle(fontSize: 20),))
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Quantity",style: TextStyle(fontSize: 20),)),
                     Expanded(
                         child: ValueListenableBuilder<int?>(valueListenable: quantityController,builder :(context,data,_){
                           return Text(data.toString(),style: TextStyle(fontSize: 20),);
                     })
                     )
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Shipping Charge",style: TextStyle(fontSize: 20),)),
                     Expanded(child: Text("₹ 40",style: TextStyle(fontSize: 20),))
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Total Tax",style: TextStyle(fontSize: 20),)),
                     Expanded(child: Text("₹ 50",style: TextStyle(fontSize: 20),))
                   ]
                 ),Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text("Total Price",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),)),
                     Expanded(
                        child: ValueListenableBuilder<int?>(valueListenable: quantityController, builder: (context,quant,_){
                          return Container(child: Text("₹ ${quant! * data.price}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),));
                        }),
                     )
                   ]
                 ),
               ],
             ),
           ),
           ValueListenableBuilder<int?>(valueListenable: quantityController, builder: (context,quant,_){
             return FilledButton(onPressed: (){
               var name = nameController.text;
               int mobile = int.parse(mobileController.text);
               var state = stateController.text;
               var district = districtController.text;
               int pincode = int.parse(pincodeController.text);
               var city = cityController.text;
               var address = addressController.text;
               int quantity = quantityController.value!;
               var productId = data.id;
               int amount = quantityController.value! * data.price;
               placeOrder(name,mobile,state,district,pincode,city,address,quantity,productId,amount);
             },
                 style: FilledButton.styleFrom(
                   backgroundColor: Colors.blue,
                   padding: EdgeInsets.symmetric(horizontal: 60,vertical: 3),
                   minimumSize: Size.zero
                 )
                 , child: Text("Pay ₹ ${quant! * data.price}",style: TextStyle(color: Colors.white,fontSize: 20),));
           })
         ],
       ));
  }
}