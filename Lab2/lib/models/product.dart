// Model pentru un Produs
class Product {
  final String id;
  final String title;
  final String brand;
  final double price;
  final double? oldPrice;
  final int? discount; // Procentajul de discount
  final List<String> imageUrls;
  final double rating;
  final int reviews;
  final bool isNew;
  final String description;
  final List<String> availableSizes;
  final List<String> availableColors;

  Product({
    required this.id,
    required this.title,
    required this.brand,
    required this.price,
    this.oldPrice,
    this.discount,
    required this.imageUrls,
    required this.rating,
    required this.reviews,
    required this.isNew,
    required this.description,
    required this.availableSizes,
    required this.availableColors,
  });

  // Metodă statică pentru a crea un obiect Product dintr-o Mapă JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      title: json['title'] as String,
      brand: json['brand'] as String,
      // Datele numerice pot veni ca int sau double, le convertim la double.
      price: (json['price'] as num).toDouble(),
      oldPrice: (json['oldPrice'] as num?)?.toDouble(),
      discount: json['discount'] as int?,

      // Listele trebuie convertite explicit.
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      availableSizes: List<String>.from(json['availableSizes'] ?? []),
      availableColors: List<String>.from(json['availableColors'] ?? []),

      rating: (json['rating'] as num).toDouble(),
      reviews: json['reviews'] as int,
      isNew: json['isNew'] as bool,
      description: json['description'] as String,
    );
  }
}