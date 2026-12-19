/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class IdeaSupport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IdeaSupport._({
    this.id,
    required this.ideaId,
    required this.userId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory IdeaSupport({
    int? id,
    required int ideaId,
    required _isc.UuidValue userId,
    DateTime? createdAt,
  }) = _IdeaSupportImpl;

  factory IdeaSupport.fromJson(Map<String, dynamic> jsonSerialization) {
    return IdeaSupport(
      id: jsonSerialization['id'] as int?,
      ideaId: jsonSerialization['ideaId'] as int,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ideaId;

  _isc.UuidValue userId;

  DateTime createdAt;

  /// Returns a shallow copy of this [IdeaSupport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IdeaSupport copyWith({
    int? id,
    int? ideaId,
    _isc.UuidValue? userId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdeaSupport',
      if (id != null) 'id': id,
      'ideaId': ideaId,
      'userId': userId.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IdeaSupport',
      if (id != null) 'id': id,
      'ideaId': ideaId,
      'userId': userId.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IdeaSupportImpl extends IdeaSupport {
  _IdeaSupportImpl({
    int? id,
    required int ideaId,
    required _isc.UuidValue userId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ideaId: ideaId,
         userId: userId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [IdeaSupport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IdeaSupport copyWith({
    Object? id = _Undefined,
    int? ideaId,
    _isc.UuidValue? userId,
    DateTime? createdAt,
  }) {
    return IdeaSupport(
      id: id is int? ? id : this.id,
      ideaId: ideaId ?? this.ideaId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
