import 'package:equatable/equatable.dart';

class OrganizationRegistration extends Equatable {
  String? organizationName;
  String? ownerName;
  String? panNumber;
  String? gstNumber;
  String? aadhaarNumber;
  String? mobileNumber;
  String? address;


  OrganizationRegistration({
    this.organizationName,
    this.ownerName,
    this.panNumber,
    this.gstNumber,
    this.aadhaarNumber,
    this.mobileNumber,
    this.address,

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

  ];
  OrganizationRegistration copyWith({
    String? organizationName,
    String? ownerName,
    String? panNumber,
    String? gstNumber,
    String? aadhaarNumber,
    String? mobileNumber,
    String? address,

  }) {
    return OrganizationRegistration(
      organizationName: organizationName ?? this.organizationName,
      ownerName: ownerName ?? this.ownerName,
      panNumber: panNumber ?? this.panNumber,
      gstNumber: gstNumber ?? this.gstNumber,
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      address: address ?? this.address,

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