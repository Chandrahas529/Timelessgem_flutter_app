class ProductModel {
  final String name;
  final String id;
  final String brand;
  final String modelNumber;
  final String description;
  final bool todaysOffer;
  final bool launched;
  final bool bestSelling;
  final int price;
  final int discount;
  final int discountPrice;
  final int stockQuantity;
  final String availability;
  final String categorie;
  final String publish;
  final String date;
  final List<SpecificationModel> specification;
  final List<imageModel> images;
  final List<tagModel> tags;
  // Helper function to safely parse int (handles String, int, or null)
  int parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
  ProductModel({required this.id, required this.specification, required this.name, required this.brand, required this.modelNumber, required this.description, required this.todaysOffer, required this.launched, required this.bestSelling, required this.price, required this.discount, required this.discountPrice, required this.stockQuantity, required this.availability, required this.categorie, required this.publish, required this.date, required this.images, required this.tags});
  factory ProductModel.fromJsom(Map<String,dynamic> json){
    var imageList = (json['images'] as List<dynamic>? ?? [])
        .map((e) => imageModel.fromJson(e))
        .toList();

    var tagList = (json['tags'] as List<dynamic>? ?? [])
        .map((e) => tagModel.fromJson(e))
        .toList();
    final specList = (json['specifications'] as List<dynamic>? ?? [])
        .expand((e) => e as List<dynamic>)
        .map((e) => SpecificationModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return ProductModel(id: json["_id"],specification: specList,name: json['name'] ?? '', brand: json['brand'] ?? '', modelNumber: json['modelNumber'] ?? '', description: json['description'] ?? '', todaysOffer: json['todaysOffer'] ?? false, launched: json['launched'] ?? false, bestSelling: json['bestSelling'] ?? false, price: json['price'] ?? 0, discount: json['discount'] ?? 0, discountPrice: json['discountedPrice'] ?? 0, stockQuantity: json['stockQuantity'] ?? 0, availability: json['availablilty'] ?? '', categorie: json['categorie'] ?? '', publish: json['publish'] ?? '', date: json['date'] ?? '', images: imageList, tags:tagList);
  }
}
class SpecificationModel{
  final int id;
  final String speciality;
  final String value;
  SpecificationModel({required this.id, required this.speciality, required this.value});
  factory SpecificationModel.fromJson(Map<String,dynamic> json){
    return SpecificationModel(id: json['id'] ?? 0, speciality: json['speciality'] ?? "", value: json['value'] ?? '');
  }
}
class tagModel{
  final int id;
  final String tag;
  tagModel({required this.id,required this.tag});
  factory tagModel.fromJson(Map<String,dynamic> json){
    return tagModel(id: json['id'] ?? 0, tag: json['tag'] ?? "");
  }
}
class imageModel{
  final int id;
  final String src;
  imageModel({required this.id, required this.src});
  factory imageModel.fromJson(Map<String,dynamic> json){
    return imageModel(id: json['id'] ?? 0, src: json['src']?? "");
  }
}