/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class CategoryModel {
  final String categoryId;
  final String name;
  final String imageUrl;
  final String description;
  final bool isActive;
  final DateTime? createdAt;

  const CategoryModel({required this.categoryId, required this.name, this.imageUrl = '', this.description = '', this.isActive = true, this.createdAt});

  factory CategoryModel.fromMap(Map<String, dynamic> map) => CategoryModel(categoryId: map['categoryId'] ?? '', name: map['name'] ?? '', imageUrl: map['imageUrl'] ?? '', description: map['description'] ?? '', isActive: map['isActive'] ?? true, createdAt: dateFromJson(map['createdAt']));

  Map<String, dynamic> toMap() => {'categoryId': categoryId, 'name': name, 'imageUrl': imageUrl, 'description': description, 'isActive': isActive, 'createdAt': timestampFromDate(createdAt)};
}
