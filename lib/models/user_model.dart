/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String mobile;
  final String role;
  final String profileImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isActive;

  const UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.mobile,
    this.role = 'customer',
    this.profileImage = '',
    this.createdAt,
    this.updatedAt,
    this.isActive = true,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        uid: map['uid'] ?? '',
        fullName: map['fullName'] ?? '',
        email: map['email'] ?? '',
        mobile: map['mobile'] ?? '',
        role: map['role'] ?? 'customer',
        profileImage: map['profileImage'] ?? '',
        createdAt: dateFromJson(map['createdAt']),
        updatedAt: dateFromJson(map['updatedAt']),
        isActive: map['isActive'] ?? true,
      );

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'fullName': fullName,
        'email': email,
        'mobile': mobile,
        'role': role,
        'profileImage': profileImage,
        'createdAt': timestampFromDate(createdAt),
        'updatedAt': timestampFromDate(updatedAt),
        'isActive': isActive,
      };

  UserModel copyWith({String? fullName, String? mobile, String? profileImage, DateTime? updatedAt, bool? isActive}) => UserModel(
        uid: uid,
        fullName: fullName ?? this.fullName,
        email: email,
        mobile: mobile ?? this.mobile,
        role: role,
        profileImage: profileImage ?? this.profileImage,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        isActive: isActive ?? this.isActive,
      );
}
