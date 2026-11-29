class InvitationModel {
  final int requestId;
  final int? senderUserId;
  final String? senderUserName;
  final int? senderOrganizationId;
  final String? senderOrganizationName;
  final int? receiverUserId;
  final String? receiverUserName;
  final int? receiverOrganizationId;
  final String? receiverOrganizationName;
  final String status;
  final String createdAt;

  const InvitationModel({
    required this.requestId,
    this.senderUserId,
    this.senderUserName,
    this.senderOrganizationId,
    this.senderOrganizationName,
    this.receiverUserId,
    this.receiverUserName,
    this.receiverOrganizationId,
    this.receiverOrganizationName,
    required this.status,
    required this.createdAt,
  });

  factory InvitationModel.fromJson(Map<String, dynamic> json) {
    return InvitationModel(
      requestId: json['requestId'] as int,
      senderUserId: json['senderUserId'] as int?,
      senderUserName: json['senderUserName'] as String?,
      senderOrganizationId: json['senderOrganizationId'] as int?,
      senderOrganizationName: json['senderOrganizationName'] as String?,
      receiverUserId: json['receiverUserId'] as int?,
      receiverUserName: json['receiverUserName'] as String?,
      receiverOrganizationId: json['receiverOrganizationId'] as int?,
      receiverOrganizationName: json['receiverOrganizationName'] as String?,
      status: (json['status'] as String?) ?? 'PENDING',
      createdAt: (json['createdAt'] as String?) ?? '',
    );
  }

  /// Display name of whoever sent the invitation.
  String get senderDisplayName =>
      senderOrganizationName ?? senderUserName ?? 'Unknown';
}

