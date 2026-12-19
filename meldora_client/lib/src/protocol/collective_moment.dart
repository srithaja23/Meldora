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
import 'collective_moment_type.dart' as _iyxssxo6;

abstract class CollectiveMoment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollectiveMoment._({
    required this.roomId,
    required this.type,
    required this.title,
    required this.message,
    required this.durationSeconds,
    required this.startsAt,
    required this.endsAt,
    required this.triggeredByName,
    required this.isActive,
  });

  factory CollectiveMoment({
    required int roomId,
    required _iyxssxo6.CollectiveMomentType type,
    required String title,
    required String message,
    required int durationSeconds,
    required DateTime startsAt,
    required DateTime endsAt,
    required String triggeredByName,
    required bool isActive,
  }) = _CollectiveMomentImpl;

  factory CollectiveMoment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectiveMoment(
      roomId: jsonSerialization['roomId'] as int,
      type: _iyxssxo6.CollectiveMomentType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      durationSeconds: jsonSerialization['durationSeconds'] as int,
      startsAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startsAt'],
      ),
      endsAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
      triggeredByName: jsonSerialization['triggeredByName'] as String,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  int roomId;

  _iyxssxo6.CollectiveMomentType type;

  String title;

  String message;

  int durationSeconds;

  DateTime startsAt;

  DateTime endsAt;

  String triggeredByName;

  bool isActive;

  /// Returns a shallow copy of this [CollectiveMoment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollectiveMoment copyWith({
    int? roomId,
    _iyxssxo6.CollectiveMomentType? type,
    String? title,
    String? message,
    int? durationSeconds,
    DateTime? startsAt,
    DateTime? endsAt,
    String? triggeredByName,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectiveMoment',
      'roomId': roomId,
      'type': type.toJson(),
      'title': title,
      'message': message,
      'durationSeconds': durationSeconds,
      'startsAt': startsAt.toJson(),
      'endsAt': endsAt.toJson(),
      'triggeredByName': triggeredByName,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectiveMoment',
      'roomId': roomId,
      'type': type.toJson(),
      'title': title,
      'message': message,
      'durationSeconds': durationSeconds,
      'startsAt': startsAt.toJson(),
      'endsAt': endsAt.toJson(),
      'triggeredByName': triggeredByName,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CollectiveMomentImpl extends CollectiveMoment {
  _CollectiveMomentImpl({
    required int roomId,
    required _iyxssxo6.CollectiveMomentType type,
    required String title,
    required String message,
    required int durationSeconds,
    required DateTime startsAt,
    required DateTime endsAt,
    required String triggeredByName,
    required bool isActive,
  }) : super._(
         roomId: roomId,
         type: type,
         title: title,
         message: message,
         durationSeconds: durationSeconds,
         startsAt: startsAt,
         endsAt: endsAt,
         triggeredByName: triggeredByName,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [CollectiveMoment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollectiveMoment copyWith({
    int? roomId,
    _iyxssxo6.CollectiveMomentType? type,
    String? title,
    String? message,
    int? durationSeconds,
    DateTime? startsAt,
    DateTime? endsAt,
    String? triggeredByName,
    bool? isActive,
  }) {
    return CollectiveMoment(
      roomId: roomId ?? this.roomId,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      triggeredByName: triggeredByName ?? this.triggeredByName,
      isActive: isActive ?? this.isActive,
    );
  }
}
