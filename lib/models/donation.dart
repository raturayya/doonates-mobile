class Donation {
  final int id;
  final String foodName;
  final String category;
  final String portions;
  final String expiryDate;
  final String pickupTime;
  final String description;
  final String organizationName;
  final String organizationType;
  final String location;
  final String status;

  Donation({
    required this.id,
    required this.foodName,
    required this.category,
    required this.portions,
    required this.expiryDate,
    required this.pickupTime,
    required this.description,
    required this.organizationName,
    required this.organizationType,
    required this.location,
    required this.status,
  });

  factory Donation.fromJson(Map<String, dynamic> json) {
    return Donation(
      id: json['id'],
      foodName: json['food_name'],
      category: json['category'],
      portions: json['portions'],
      expiryDate: json['expiry_date'],
      pickupTime: json['pickup_time'],
      description: json['description'],
      organizationName: json['organization_name'],
      organizationType: json['organization_type'],
      location: json['location'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'food_name': foodName,
      'category': category,
      'portions': portions,
      'expiry_date': expiryDate,
      'pickup_time': pickupTime,
      'description': description,
      'organization_name': organizationName,
      'organization_type': organizationType,
      'location': location,
      'status': status,
    };
  }
}
