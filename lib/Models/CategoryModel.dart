import 'dart:convert';

class Categorymodel {
  final String categorie;
  final String src;
  Categorymodel({required this.categorie,required this.src});
  factory Categorymodel.fromJson(Map<String,dynamic> json){
    return Categorymodel(categorie: json['categorie'] ?? '', src: json['src'] ?? '');
  }
}