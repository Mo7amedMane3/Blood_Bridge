class SignUpModel {
  final String fullName;
  final String gender;
  final String bloodType;
  final String lastBloodDonation;
  final String dateOfBirth;
  final String mobile;
  final String location; // String address
  final double latitude; // Numeric coordinates
  final double longitude;
  final String email;
  final String password;
  final String confirmPassword;

  SignUpModel({
    required this.fullName,
    required this.gender,
    required this.bloodType,
    required this.lastBloodDonation,
    required this.dateOfBirth,
    required this.mobile,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  // Original constructor for backward compatibility
  SignUpModel.withoutCoordinates({
    required this.fullName,
    required this.gender,
    required this.bloodType,
    required this.lastBloodDonation,
    required this.dateOfBirth,
    required this.mobile,
    required this.location,
    required this.email,
    required this.password,
    required this.confirmPassword,
  })  : latitude = 0.0,
        longitude = 0.0;

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'gender': gender,
      'bloodType': bloodType,
      'lastBloodDonation': lastBloodDonation,
      'dateOfBirth': dateOfBirth,
      'mobile': mobile,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
    };
  }

  SignUpModel copyWith({
    String? fullName,
    String? gender,
    String? bloodType,
    String? lastBloodDonation,
    String? dateOfBirth,
    String? mobile,
    String? location,
    double? latitude,
    double? longitude,
    String? email,
    String? password,
    String? confirmPassword,
  }) {
    return SignUpModel(
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      bloodType: bloodType ?? this.bloodType,
      lastBloodDonation: lastBloodDonation ?? this.lastBloodDonation,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      mobile: mobile ?? this.mobile,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
    );
  }
}
