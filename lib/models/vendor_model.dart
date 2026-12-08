class VendorModel {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String businessName;
  final String city;
  final String category;
  final String membershipPlan;
  final String profilePhotoUrl;
  final bool isVerified;

  VendorModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.businessName,
    required this.city,
    required this.category,
    required this.membershipPlan,
    required this.profilePhotoUrl,
    required this.isVerified,
  });

  VendorModel copyWith({
    String? id,
    String? name,
    String? email,
    String? mobile,
    String? businessName,
    String? city,
    String? category,
    String? membershipPlan,
    String? profilePhotoUrl,
    bool? isVerified,
  }) {
    return VendorModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      businessName: businessName ?? this.businessName,
      city: city ?? this.city,
      category: category ?? this.category,
      membershipPlan: membershipPlan ?? this.membershipPlan,
      profilePhotoUrl: profilePhotoUrl ?? this.profilePhotoUrl,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  factory VendorModel.initial() {
    return VendorModel(
      id: 'v_001',
      name: 'Aarav Shah',
      email: 'aarav@aaravwoodcraft.in',
      mobile: '+91 9876543210',
      businessName: 'Aarav Woodcraft & Interiors',
      city: 'Ahmedabad',
      category: 'Furniture & Interiors',
      membershipPlan: 'Free',
      profilePhotoUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      isVerified: true,
    );
  }
}
