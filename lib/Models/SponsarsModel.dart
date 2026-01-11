class Sponsarsmodel {
  final String brand;
  final String src;
  Sponsarsmodel({required this.brand, required this.src});
  factory Sponsarsmodel.fromJson(Map<String,dynamic> Json){
    return Sponsarsmodel(brand: Json['brand'] ?? '', src: Json['src'] ?? '');
  }
}