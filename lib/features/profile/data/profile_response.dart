import 'package:equatable/equatable.dart';

class ProfileModel extends Equatable {
   int? id;
   String? name;
   String? username;
   String? email;
   String? phoneNumber;
   String? gender;
   String? userRole;
   bool? hasOrganization;
   int? organizationCount;

   ProfileModel({
    this.id,
    this.name,
    this.username,
    this.email,
    this.phoneNumber,
    this.gender,
    this.userRole,
    this.hasOrganization,
    this.organizationCount,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      gender: json['gender'] as String?,
      userRole: json['userRole'] as String?,
      hasOrganization: json['hasOrganization'] as bool?,
      organizationCount: json['organizationCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'phoneNumber': phoneNumber,
      'gender': gender,
      'userRole': userRole,
      'hasOrganization': hasOrganization,
      'organizationCount': organizationCount,
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    username,
    email,
    phoneNumber,
    gender,
    userRole,
    hasOrganization,
    organizationCount
  ];
  ProfileModel copyWith({
    int? id,
    String? name,
    String? username,
    String? email,
    String? phoneNumber,
    String? gender,
    String? userRole,
    bool? hasOrganization,
    int? organizationCount,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      userRole: userRole ?? this.userRole,
      hasOrganization: hasOrganization ?? this.hasOrganization,
      organizationCount: organizationCount ?? this.organizationCount,
    );
  }
}