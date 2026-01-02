class EditInfoModel {
  final String fullName;
  final String mobile;
  final String location;
  final String email;

  EditInfoModel({
    required this.fullName,
    required this.mobile,
    required this.location,
    required this.email,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'mobile': mobile,
        'location': location,
        'email': email,
      };
}
