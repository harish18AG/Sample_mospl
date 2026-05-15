/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class AdminModel {
  final String adminId;
  final String uid;
  final String email;
  final String name;
  final List<String> permissions;
  final DateTime? createdAt;
  final bool isActive;

  const AdminModel({required this.adminId, required this.uid, required this.email, required this.name, this.permissions = const [], this.createdAt, this.isActive = true});

  factory AdminModel.fromMap(Map<String, dynamic> map) => AdminModel(
        adminId: map['adminId'] ?? '',
        uid: map['uid'] ?? '',
        email: map['email'] ?? '',
        name: map['name'] ?? '',
        permissions: List<String>.from(map['permissions'] ?? []),
        createdAt: dateFromJson(map['createdAt']),
        isActive: map['isActive'] ?? true,
      );

  Map<String, dynamic> toMap() => {'adminId': adminId, 'uid': uid, 'email': email, 'name': name, 'permissions': permissions, 'createdAt': timestampFromDate(createdAt), 'isActive': isActive};
}
