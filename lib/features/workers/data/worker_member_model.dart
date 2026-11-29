class WorkerMemberModel {
  final int userId;
  final String name;
  final String username;
  final String role;
  final String status;
  final String joinedAt;

  const WorkerMemberModel({
    required this.userId,
    required this.name,
    required this.username,
    required this.role,
    required this.status,
    required this.joinedAt,
  });

  factory WorkerMemberModel.fromJson(Map<String, dynamic> json) {
    return WorkerMemberModel(
      userId: (json['userId'] as int?) ?? 0,
      name: (json['name'] as String?) ?? '',
      username: (json['username'] as String?) ?? '',
      role: (json['role'] as String?) ?? '',
      status: (json['status'] as String?) ?? '',
      joinedAt: (json['joinedAt'] as String?) ?? '',
    );
  }
}

