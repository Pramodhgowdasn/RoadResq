class UserProfile {
  final String uid;
  final String name;
  final String email;
  final String phoneNumber;
  final String vehicleType;
  final String vehicleModel;
  final String emergencyContact;
  final String bloodGroup;

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.vehicleType,
    required this.vehicleModel,
    required this.emergencyContact,
    required this.bloodGroup,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'emergencyContact': emergencyContact,
      'bloodGroup': bloodGroup,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      vehicleType: map['vehicleType'] ?? '',
      vehicleModel: map['vehicleModel'] ?? '',
      emergencyContact: map['emergencyContact'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
    );
  }
}
