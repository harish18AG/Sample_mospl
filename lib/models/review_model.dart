/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class ReviewModel {
  final String reviewId;
  final String userId;
  final String productId;
  final double rating;
  final String comment;
  final DateTime? createdAt;

  const ReviewModel({required this.reviewId, required this.userId, required this.productId, required this.rating, this.comment = '', this.createdAt});

  factory ReviewModel.fromMap(Map<String, dynamic> map) => ReviewModel(reviewId: map['reviewId'] ?? '', userId: map['userId'] ?? '', productId: map['productId'] ?? '', rating: (map['rating'] ?? 0).toDouble(), comment: map['comment'] ?? '', createdAt: dateFromJson(map['createdAt']));

  Map<String, dynamic> toMap() => {'reviewId': reviewId, 'userId': userId, 'productId': productId, 'rating': rating, 'comment': comment, 'createdAt': timestampFromDate(createdAt)};
}
