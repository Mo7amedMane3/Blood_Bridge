class UserInfoModel {
  final int userID;
  final String fullName;
  final String gender;
  final String bloodType;
  final DateTime lastBloodDonation;
  final DateTime dateOfBirth;
  final String mobile;
  final String location;
  final String email;
  final int livesSaved;
  final DateTime nextDonationDate;
  final bool notificationEnabled;
  final String? profilePictureUrl;
  final bool isVerified;
  final String? emailVerificationCodeId;

  UserInfoModel({
    required this.userID,
    required this.fullName,
    required this.gender,
    required this.bloodType,
    required this.lastBloodDonation,
    required this.dateOfBirth,
    required this.mobile,
    required this.location,
    required this.email,
    required this.livesSaved,
    required this.nextDonationDate,
    required this.notificationEnabled,
    this.profilePictureUrl,
    required this.isVerified,
    this.emailVerificationCodeId,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      userID: json['userID'],
      fullName: json['fullName'],
      gender: json['gender'],
      bloodType: json['bloodType'],
      lastBloodDonation: DateTime.parse(json['lastBloodDonation']),
      dateOfBirth: DateTime.parse(json['dateOfBirth']),
      mobile: json['mobile'],
      location: json['location'],
      email: json['email'],
      livesSaved: json['livesSaved'],
      nextDonationDate: DateTime.parse(json['nextDonationDate']),
      notificationEnabled: json['notificationEnabled'],
      profilePictureUrl: json['profilePictureUrl'],
      isVerified: json['isVerified'],
      emailVerificationCodeId: json['emailVerificationCodeId'],
    );
  }
}
