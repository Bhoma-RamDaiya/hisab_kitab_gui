import 'package:equatable/equatable.dart';

class MembershipRequestModel extends Equatable {
  int? receiverUserId;
  int? receiverOrganizationId;
  int? senderOrganizationId;
  String? remark;

  String? gender;
  String? userRole;
  bool? hasOrganization;
  int? organizationCount;

  MembershipRequestModel({
    this.receiverUserId,
    this.receiverOrganizationId,
    this.senderOrganizationId,
    this.remark,

  });

  factory MembershipRequestModel.fromJson(Map<String, dynamic> json) {
    return MembershipRequestModel(
      receiverUserId: json['id'] as int?,
      receiverOrganizationId: json['receiverOrganizationId'] as int?,
      senderOrganizationId: json['senderOrganizationId'] as int?,
      remark: json['remark'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'receiverUserId': receiverUserId,
      'receiverOrganizationId': receiverOrganizationId,
      'senderOrganizationId': senderOrganizationId,
      'remark': remark,

    };
  }

  @override
  List<Object?> get props => [
    receiverUserId,
    receiverOrganizationId,
    senderOrganizationId,
    remark,

  ];
  MembershipRequestModel copyWith({
    int? receiverUserId,
    int? receiverOrganizationId,
    int? senderOrganizationId,
    String? remark,

  }) {
    return MembershipRequestModel(
      receiverUserId: receiverUserId ?? this.receiverUserId,
      receiverOrganizationId: receiverOrganizationId ?? this.receiverOrganizationId,
      senderOrganizationId: senderOrganizationId ?? this.senderOrganizationId,
      remark: remark ?? this.remark,

    );
  }
}