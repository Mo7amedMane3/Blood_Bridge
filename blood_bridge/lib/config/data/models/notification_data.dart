class NotificationData {
  final String reason;
  final String gender;
  final String latitude;
  final String hospitalLongitude;
  final DateTime appointment;
  final String bloodType;
  final String forWhom;
  final String hospitalLatitude;
  final String requestId;
  final String userMobile;
  final String userEmail;
  final String hospital;
  final String longitude;
  final String userBloodType;
  final String patientName;
  final String quantity;
  final String requestType;
  final String userLongitude;
  final String? userProfilePicture;
  final String userFullName;
  final String userLocation;
  final String userLatitude;
  final String phone;
  final String userGender;
  final String location;
  final String userRole;
  final String age;
  final String status;
  final String deleted;

  NotificationData({
    required this.reason,
    required this.deleted,
    required this.gender,
    required this.latitude,
    required this.hospitalLongitude,
    required this.appointment,
    required this.bloodType,
    required this.forWhom,
    required this.hospitalLatitude,
    required this.requestId,
    required this.userMobile,
    required this.userEmail,
    required this.hospital,
    required this.longitude,
    required this.userBloodType,
    required this.patientName,
    required this.quantity,
    required this.requestType,
    required this.userLongitude,
    this.userProfilePicture,
    required this.userFullName,
    required this.userLocation,
    required this.userLatitude,
    required this.phone,
    required this.userGender,
    required this.location,
    required this.userRole,
    required this.age,
    required this.status,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      reason: json['reason'] as String,
      deleted: json['Deleted'] as String,
      gender: json['gender'] as String,
      latitude: json['latitude'] as String,
      hospitalLongitude: json['hospitalLongitude'] as String,
      appointment: DateTime.parse(json['appointment'] as String),
      bloodType: json['bloodType'] as String,
      forWhom: json['forWhom'] as String,
      hospitalLatitude: json['hospitalLatitude'] as String,
      requestId: json['requestId'] as String,
      userMobile: json['userMobile'] as String,
      userEmail: json['userEmail'] as String,
      hospital: json['hospital'] as String,
      longitude: json['longitude'] as String,
      userBloodType: json['userBloodType'] as String,
      patientName: json['patientName'] as String,
      quantity: json['quantity'] as String,
      requestType: json['requestType'] as String,
      userLongitude: json['userLongitude'] as String,
      userProfilePicture: json['userProfilePicture'] as String?,
      userFullName: json['userFullName'] as String,
      userLocation: json['userLocation'] as String,
      userLatitude: json['userLatitude'] as String,
      phone: json['phone'] as String,
      userGender: json['userGender'] as String,
      location: json['location'] as String,
      userRole: json['userRole'] as String,
      age: json['age'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'reason': reason,
        'gender': gender,
        'latitude': latitude,
        'hospitalLongitude': hospitalLongitude,
        'appointment': appointment.toIso8601String(),
        'bloodType': bloodType,
        'forWhom': forWhom,
        'hospitalLatitude': hospitalLatitude,
        'requestId': requestId,
        'userMobile': userMobile,
        'userEmail': userEmail,
        'hospital': hospital,
        'longitude': longitude,
        'userBloodType': userBloodType,
        'patientName': patientName,
        'quantity': quantity,
        'requestType': requestType,
        'userLongitude': userLongitude,
        'userProfilePicture': userProfilePicture,
        'userFullName': userFullName,
        'userLocation': userLocation,
        'userLatitude': userLatitude,
        'phone': phone,
        'userGender': userGender,
        'location': location,
        'userRole': userRole,
        'age': age,
        'status': status,
      };
}
