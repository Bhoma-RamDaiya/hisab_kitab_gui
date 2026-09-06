import 'package:equatable/equatable.dart';

class OrganizationRegistration extends Equatable {
  String? organizationName;
  String? ownerName;
  String? panNumber;
  String? gstNumber;
  String? aadhaarNumber;
  String? mobileNumber;
  String? address;
  String? alterEmail;
  String? alterMobileNumber;
  String? website;
  String? city;
  String? email;
  int? stateId;
  int? countryId;

  OrganizationRegistration({
    this.organizationName,
    this.ownerName,
    this.panNumber,
    this.gstNumber,
    this.aadhaarNumber,
    this.mobileNumber,
    this.address,
    this.alterEmail,
    this.alterMobileNumber,
    this.website,
    this.city,
    this.stateId,
    this.countryId,
    this.email,
  });

  factory OrganizationRegistration.fromJson(Map<String, dynamic> json) {
    return OrganizationRegistration(
      organizationName: json['organizationName'] as String?,
      ownerName: json['ownerName'] as String?,
      panNumber: json['panNumber'] as String?,
      gstNumber: json['gstNumber'] as String?,
      aadhaarNumber: json['aadhaarNumber'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      address: json['address'] as String?,
      alterEmail: json['alterEmail'] as String?,
      alterMobileNumber: json['alterMobileNumber'] as String?,
      website: json['website'] as String?,
      city: json['city'] as String?,
      stateId: json['stateId'] as int?,
      countryId: json['countryId'] as int?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'organizationName': organizationName,
      'ownerName': ownerName,
      'panNumber': panNumber,
      'gstNumber': gstNumber,
      'aadhaarNumber': aadhaarNumber,
      'mobileNumber': mobileNumber,
      'address': address,
      'alterEmail': alterEmail,
      'alterMobileNumber': alterMobileNumber,
      'website': website,
      'city': city,
      'stateId': stateId,
      'countryId': countryId,
      'email': email,
    };
  }

  @override
  List<Object?> get props => [
    organizationName,
    ownerName,
    panNumber,
    gstNumber,
    aadhaarNumber,
    mobileNumber,
    address,
    alterEmail,
    alterMobileNumber,
    website,
    city,
    stateId,
    countryId,
    email,
  ];

  OrganizationRegistration copyWith({
    String? organizationName,
    String? ownerName,
    String? panNumber,
    String? gstNumber,
    String? aadhaarNumber,
    String? mobileNumber,
    String? address,
    String? alterEmail,
    String? alterMobileNumber,
    String? website,
    String? city,
    int? stateId,
    int? countryId,
    String? email,
  }) {
    return OrganizationRegistration(
      organizationName: organizationName ?? this.organizationName,
      ownerName: ownerName ?? this.ownerName,
      panNumber: panNumber ?? this.panNumber,
      gstNumber: gstNumber ?? this.gstNumber,
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      address: address ?? this.address,
      alterEmail: alterEmail ?? this.alterEmail,
      alterMobileNumber: alterMobileNumber ?? this.alterMobileNumber,
      website: website ?? this.website,
      city: city ?? this.city,
      stateId: stateId ?? this.stateId,
      countryId: countryId ?? this.countryId,
      email: email ?? this.email,
    );
  }
}



class OrganizationRegistrationResponse extends Equatable {
  int? registrationId;
  int? applicantId;
  String? applicantName;
  String? applicantUserName;
  String? organizationName;
  String? ownerName;
  String? mobileNumber;
  String? status;
  String? createdAt;


  OrganizationRegistrationResponse({
    this.registrationId,
    this.applicantId,
    this.applicantName,
    this.applicantUserName,
    this.organizationName,
    this.ownerName,
    this.mobileNumber,
    this.status,
    this.createdAt,

  });

  factory OrganizationRegistrationResponse.fromJson(Map<String, dynamic> json) {
    return OrganizationRegistrationResponse(
      registrationId: json['registrationId'],
      applicantId: json['applicantId'],
      applicantName: json['applicantName'] as String?,
      applicantUserName: json['applicantUserName'] as String?,
      organizationName: json['organizationName'] as String?,
      ownerName: json['ownerName'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'registrationId': registrationId,
      'applicantId': applicantId,
      'applicantName': applicantName,
      'applicantUserName': applicantUserName,
      'organizationName': organizationName,
      'ownerName': ownerName,
      'mobileNumber': mobileNumber,
      'status': status,
      'createdAt': createdAt,
    };
  }

  @override
  List<Object?> get props => [
    registrationId,
    applicantId,
    applicantName,
    applicantUserName,
    organizationName,
    ownerName,
    mobileNumber,
    status,
    createdAt
  ];
  OrganizationRegistrationResponse copyWith({
    int? registrationId,
    int? applicantId,
    String? applicantName,
    String? applicantUserName,
    String? organizationName,
    String? ownerName,
    String? mobileNumber,
    String? status,
    String? createdAt,

  }) {
    return OrganizationRegistrationResponse(
      registrationId: registrationId ?? this.registrationId,
      applicantId: applicantId ?? this.applicantId,
      applicantName: applicantName ?? this.applicantName,
      applicantUserName: applicantUserName ?? this.applicantUserName,
      organizationName: organizationName ?? this.organizationName,
      ownerName: ownerName ?? this.ownerName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      status: status ?? this.status,
      createdAt: createdAt??this.createdAt,
    );
  }
}



class OrganizationResponse extends Equatable {
  final int? id;
  final int? registrationId;
  final String? organizationName;
  final String? organizationCode;
  final String? address;
  final String? phoneNumber;
  final String? gstNumber;
  final String? panNumber;
  final String? status;
  final String? mobileNumber;

  const OrganizationResponse({
    this.id,
    this.registrationId,
    this.organizationName,
    this.organizationCode,
    this.address,
    this.phoneNumber,
    this.gstNumber,
    this.panNumber,
    this.status,
    this.mobileNumber,
  });

  factory OrganizationResponse.fromJson(Map<String, dynamic> json) {
    return OrganizationResponse(
      id: json['id'] as int?,
      registrationId: json['registrationId'] ,
      organizationName: json['organizationName'] as String?,
      organizationCode: json['organizationCode'] as String?,
      address: json['address'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      gstNumber: json['gstNumber'] as String?,
      panNumber: json['panNumber'] as String?,
      status: json['status'] as String?,
      mobileNumber: json['mobileNumber'] ,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'registrationId': registrationId,
      'organizationName': organizationName,
      'organizationCode': organizationCode,
      'address': address,
      'phoneNumber': phoneNumber,
      'gstNumber': gstNumber,
      'panNumber': panNumber,
      'status': status,
      'mobileNumber': mobileNumber,
    };
  }

  OrganizationResponse copyWith({
    int? id,
    int? registrationId,
    String? organizationName,
    String? organizationCode,
    String? address,
    String? phoneNumber,
    String? gstNumber,
    String? panNumber,
    String? status,
    String? mobileNumber,
  }) {
    return OrganizationResponse(
      id: id ?? this.id,
      registrationId: registrationId ?? this.registrationId,
      organizationName: organizationName ?? this.organizationName,
      organizationCode: organizationCode ?? this.organizationCode,
      address: address ?? this.address,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gstNumber: gstNumber ?? this.gstNumber,
      panNumber: panNumber ?? this.panNumber,
      status: status ?? this.status,
      mobileNumber: mobileNumber ?? this.mobileNumber,
    );
  }

  @override
  List<Object?> get props => [
    id,
    registrationId,
    organizationName,
    organizationCode,
    address,
    phoneNumber,
    gstNumber,
    panNumber,
    status,
    mobileNumber,
  ];
}