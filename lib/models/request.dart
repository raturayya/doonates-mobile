class DonationRequest {
  final int id;
  final String foodName;
  final String portions;
  final String pickupTime;
  final String organizationName;
  final String status;
  final String requestDate;
  final String? approvalDate;
  final String? completionDate;
  final String message;

  DonationRequest({
    required this.id,
    required this.foodName,
    required this.portions,
    required this.pickupTime,
    required this.organizationName,
    required this.status,
    required this.requestDate,
    this.approvalDate,
    this.completionDate,
    required this.message,
  });

  factory DonationRequest.fromJson(Map<String, dynamic> json) {
    return DonationRequest(
      id: json['id'],
      foodName: json['food_name'],
      portions: json['portions'],
      pickupTime: json['pickup_time'],
      organizationName: json['organization_name'],
      status: json['status'],
      requestDate: json['request_date'],
      approvalDate: json['approval_date'],
      completionDate: json['completion_date'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'food_name': foodName,
      'portions': portions,
      'pickup_time': pickupTime,
      'organization_name': organizationName,
      'status': status,
      'request_date': requestDate,
      'approval_date': approvalDate,
      'completion_date': completionDate,
      'message': message,
    };
  }
}
