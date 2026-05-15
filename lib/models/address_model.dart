/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

class AddressModel {
  final String addressId;
  final String userId;
  final String name;
  final String mobile;
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String pincode;
  final bool isDefault;

  const AddressModel({required this.addressId, required this.userId, required this.name, required this.mobile, required this.line1, this.line2 = '', required this.city, required this.state, required this.pincode, this.isDefault = false});

  factory AddressModel.fromMap(Map<String, dynamic> map) => AddressModel(addressId: map['addressId'] ?? '', userId: map['userId'] ?? '', name: map['name'] ?? '', mobile: map['mobile'] ?? '', line1: map['line1'] ?? '', line2: map['line2'] ?? '', city: map['city'] ?? '', state: map['state'] ?? '', pincode: map['pincode'] ?? '', isDefault: map['isDefault'] ?? false);

  Map<String, dynamic> toMap() => {'addressId': addressId, 'userId': userId, 'name': name, 'mobile': mobile, 'line1': line1, 'line2': line2, 'city': city, 'state': state, 'pincode': pincode, 'isDefault': isDefault};
}
