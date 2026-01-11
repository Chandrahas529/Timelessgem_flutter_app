import 'dart:convert';

class Ordermodel {
  final String name;
  final String id;
  final int mobile;
  final String street;
  final String city;
  final String district;
  final String state;
  final int pincode;
  final String date;
  final int quantity;
  final int amount;
  final String productId;
  final String orderStatus;
  final bool seenByAdmin;

  Ordermodel({required this.id,required this.name, required this.mobile, required this.street, required this.city, required this.district, required this.state, required this.pincode, required this.date, required this.quantity, required this.amount, required this.productId, required this.orderStatus, required this.seenByAdmin});

  factory Ordermodel.fromJson(Map<String,dynamic> json){
    return Ordermodel(id: json['_id'] ,name: json['name'], mobile: json['mobile'], street: json['street'], city: json['city'], district: json['district'], state: json['state'], pincode: json['pincode'], date: json['date'], quantity: json['quantity'], amount: json['amount'], productId: json['productId'], orderStatus: json['orderStatus'], seenByAdmin: json['seenByAdmin']);
  }
}