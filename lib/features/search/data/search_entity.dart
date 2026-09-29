import 'package:equatable/equatable.dart';

enum EntityType {
  user,
  organization,
  unknown;

  static EntityType fromString(String? value) {
    return EntityType.values.firstWhere(
          (e) => e.name.toUpperCase() == value?.toUpperCase(),
      orElse: () => EntityType.unknown,
    );
  }

  String toJson() => name.toUpperCase();
}



class SearchEntity extends Equatable {
  final int? id;
  final String? name;
  final String? username;
  final EntityType type;
  final bool alreadyMember;
  final bool requestPending;

  const SearchEntity({
    this.id,
    this.name,
    this.username,
    this.type = EntityType.unknown,
    this.alreadyMember = false,
    this.requestPending = false,
  });

  factory SearchEntity.fromJson(Map<String, dynamic> json) {
    return SearchEntity(
      id: json['id'] as int?,
      name: json['name'] as String?,
      username: json['username'] as String?,
      type: EntityType.fromString(json['type'] as String?),
      alreadyMember: json['alreadyMember'] as bool? ?? false,
      requestPending: json['requestPending'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'type': type.toJson(),
      'alreadyMember': alreadyMember,
      'requestPending': requestPending,
    };
  }

  SearchEntity copyWith({
    int? id,
    String? name,
    String? username,
    EntityType? type,
    bool? alreadyMember,
    bool? requestPending,
  }) {
    return SearchEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      type: type ?? this.type,
      alreadyMember: alreadyMember ?? this.alreadyMember,
      requestPending: requestPending ?? this.requestPending,
    );
  }
  static List<SearchEntity> listFromJson(List<dynamic> json) =>
      json.map((e) => SearchEntity.fromJson(e as Map<String, dynamic>)).toList();

  @override
  List<Object?> get props => [
    id,
    name,
    username,
    type,
    alreadyMember,
    requestPending,
  ];
}