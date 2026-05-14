class Product {
  const Product({
    required this.id,
    required this.category,
    required this.name,
    required this.shortDescription,
    required this.longDescription,
    required this.price,
    required this.offerPrice,
    required this.discountPercent,
    required this.images,
    required this.rating,
    required this.reviews,
    required this.stock,
    required this.colors,
    required this.sizes,
    required this.deliveryInfo,
  });

  final String id;
  final String category;
  final String name;
  final String shortDescription;
  final String longDescription;
  final int price;
  final int offerPrice;
  final int discountPercent;
  final List<String> images;
  final double rating;
  final List<Map<String, dynamic>> reviews;
  final int stock;
  final List<String> colors;
  final List<String> sizes;
  final String deliveryInfo;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        category: json['category'] as String,
        name: json['name'] as String,
        shortDescription: json['shortDescription'] as String,
        longDescription: json['longDescription'] as String,
        price: json['price'] as int,
        offerPrice: json['offerPrice'] as int,
        discountPercent: json['discountPercent'] as int,
        images: List<String>.from(json['images'] as List),
        rating: (json['rating'] as num).toDouble(),
        reviews: List<Map<String, dynamic>>.from(json['reviews'] as List),
        stock: json['stock'] as int,
        colors: List<String>.from(json['colors'] as List),
        sizes: List<String>.from(json['sizes'] as List),
        deliveryInfo: json['deliveryInfo'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'name': name,
        'shortDescription': shortDescription,
        'longDescription': longDescription,
        'price': price,
        'offerPrice': offerPrice,
        'discountPercent': discountPercent,
        'images': images,
        'rating': rating,
        'reviews': reviews,
        'stock': stock,
        'colors': colors,
        'sizes': sizes,
        'deliveryInfo': deliveryInfo,
      };
}
