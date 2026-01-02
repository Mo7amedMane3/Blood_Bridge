class BloodRequestModel {
  final int requestId;
  final String requestType;
  final String forWhom;
  final String patientName;
  final int age;
  final String gender;
  final String phone;
  final String bloodType;
  final String reason;
  final int quantity;
  final DateTime appointment;
  final double latitude;
  final double longitude;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String location;
  final bool confirmed;
  final String hospital;
  final User user;

  BloodRequestModel({
    required this.requestId,
    required this.requestType,
    required this.forWhom,
    required this.patientName,
    required this.age,
    required this.gender,
    required this.phone,
    required this.bloodType,
    required this.reason,
    required this.quantity,
    required this.appointment,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.location,
    required this.confirmed,
    required this.hospital,
    required this.user,
  });

  factory BloodRequestModel.fromJson(Map<String, dynamic> json) {
    return BloodRequestModel(
      requestId: json['requestId'],
      requestType: json['requestType'],
      forWhom: json['forWhom'],
      patientName: json['patientName'],
      age: json['age'],
      gender: json['gender'],
      hospital: json['hospital'],
      phone: json['phone'],
      bloodType: json['bloodType'],
      reason: json['reason'],
      quantity: json['quantity'],
      appointment: DateTime.parse(json['appointment']),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      location: json['location'],
      confirmed: json['confirmed'],
      user: User.fromJson(json['user']),
    );
  }
}

class User {
  final int userID;
  final String fullName;
  final String? profilePictureUrl;
  final String location;
  final String gender;
  final String bloodType;
  final DateTime lastBloodDonation;
  final DateTime dateOfBirth;
  final String mobile;
  final String email;
  final int livesSaved;
  final DateTime nextDonationDate;
  final bool notificationEnabled;
  final bool isVerified;
  final dynamic emailVerificationCodeId;

  User({
    required this.userID,
    required this.fullName,
    this.profilePictureUrl,
    required this.location,
    required this.gender,
    required this.bloodType,
    required this.lastBloodDonation,
    required this.dateOfBirth,
    required this.mobile,
    required this.email,
    required this.livesSaved,
    required this.nextDonationDate,
    required this.notificationEnabled,
    required this.isVerified,
    this.emailVerificationCodeId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userID: json['userID'],
      fullName: json['fullName'],
      profilePictureUrl: json['profilePictureUrl'],
      location: json['location'],
      gender: json['gender'],
      bloodType: json['bloodType'],
      lastBloodDonation: DateTime.parse(json['lastBloodDonation']),
      dateOfBirth: DateTime.parse(json['dateOfBirth']),
      mobile: json['mobile'],
      email: json['email'],
      livesSaved: json['livesSaved'],
      nextDonationDate: DateTime.parse(json['nextDonationDate']),
      notificationEnabled: json['notificationEnabled'],
      isVerified: json['isVerified'],
      emailVerificationCodeId: json['emailVerificationCodeId'],
    );
  }
}
