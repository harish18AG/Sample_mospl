/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class ProductModel {
  final String productId;
  final String name;
  final String categoryId;
  final String categoryName;
  final double price;
  final double oldPrice;
  final int offerPercent;
  final String description;
  final List<String> imageUrls;
  final double rating;
  final int stock;
  final bool isFeatured;
  final bool isActive;
  final String sourceUrl;
  final Map<String, String> specifications;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProductModel({required this.productId, required this.name, required this.categoryId, required this.categoryName, required this.price, this.oldPrice = 0, this.offerPercent = 0, required this.description, this.imageUrls = const [], this.rating = 0, this.stock = 0, this.isFeatured = false, this.isActive = true, this.sourceUrl = '', this.specifications = const {}, this.createdAt, this.updatedAt});

  factory ProductModel.fromMap(Map<String, dynamic> map) => ProductModel(
        productId: map['productId'] ?? '',
        name: map['name'] ?? '',
        categoryId: map['categoryId'] ?? '',
        categoryName: map['categoryName'] ?? '',
        price: (map['price'] ?? 0).toDouble(),
        oldPrice: (map['oldPrice'] ?? 0).toDouble(),
        offerPercent: map['offerPercent'] ?? 0,
        description: map['description'] ?? '',
        imageUrls: List<String>.from(map['imageUrls'] ?? []),
        rating: (map['rating'] ?? 0).toDouble(),
        stock: map['stock'] ?? 0,
        isFeatured: map['isFeatured'] ?? false,
        isActive: map['isActive'] ?? true,
        sourceUrl: map['sourceUrl'] ?? '',
        specifications: Map<String, String>.from(map['specifications'] ?? {}),
        createdAt: dateFromJson(map['createdAt']),
        updatedAt: dateFromJson(map['updatedAt']),
      );

  Map<String, dynamic> toMap() => {'productId': productId, 'name': name, 'categoryId': categoryId, 'categoryName': categoryName, 'price': price, 'oldPrice': oldPrice, 'offerPercent': offerPercent, 'description': description, 'imageUrls': imageUrls, 'rating': rating, 'stock': stock, 'isFeatured': isFeatured, 'isActive': isActive, 'sourceUrl': sourceUrl, 'specifications': specifications, 'createdAt': timestampFromDate(createdAt), 'updatedAt': timestampFromDate(updatedAt)};

  ProductModel copyWith({String? name, String? categoryId, String? categoryName, double? price, double? oldPrice, int? offerPercent, String? description, List<String>? imageUrls, double? rating, int? stock, bool? isFeatured, bool? isActive, String? sourceUrl, Map<String, String>? specifications, DateTime? updatedAt}) => ProductModel(productId: productId, name: name ?? this.name, categoryId: categoryId ?? this.categoryId, categoryName: categoryName ?? this.categoryName, price: price ?? this.price, oldPrice: oldPrice ?? this.oldPrice, offerPercent: offerPercent ?? this.offerPercent, description: description ?? this.description, imageUrls: imageUrls ?? this.imageUrls, rating: rating ?? this.rating, stock: stock ?? this.stock, isFeatured: isFeatured ?? this.isFeatured, isActive: isActive ?? this.isActive, sourceUrl: sourceUrl ?? this.sourceUrl, specifications: specifications ?? this.specifications, createdAt: createdAt, updatedAt: updatedAt ?? this.updatedAt);
}
