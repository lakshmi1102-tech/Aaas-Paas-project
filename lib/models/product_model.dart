class ProductModel {
  final String id;
  final String name;
  final String image;
  final String category;
  final String quantity;
  final int price;
  final String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.quantity,
    required this.price,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "image": image,
      "category": category,
      "quantity": quantity,
      "price": price,
      "description": description,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map["id"],
      name: map["name"],
      image: map["image"],
      category: map["category"],
      quantity: map["quantity"],
      price: map["price"],
      description: map["description"],
    );
  }
}