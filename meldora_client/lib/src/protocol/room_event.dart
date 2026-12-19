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

abstract class RoomEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomEvent._({
    required this.roomId,
    required this.eventType,
    required this.payloadJson,
    required this.actorName,
    required this.timestamp,
  });

  factory RoomEvent({
    required int roomId,
    required String eventType,
    required String payloadJson,
    required String actorName,
    required DateTime timestamp,
  }) = _RoomEventImpl;

  factory RoomEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomEvent(
      roomId: jsonSerialization['roomId'] as int,
      eventType: jsonSerialization['eventType'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      actorName: jsonSerialization['actorName'] as String,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  int roomId;

  String eventType;

  String payloadJson;

  String actorName;

  DateTime timestamp;

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomEvent copyWith({
    int? roomId,
    String? eventType,
    String? payloadJson,
    String? actorName,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomEvent',
      'roomId': roomId,
      'eventType': eventType,
      'payloadJson': payloadJson,
      'actorName': actorName,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomEvent',
      'roomId': roomId,
      'eventType': eventType,
      'payloadJson': payloadJson,
      'actorName': actorName,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomEventImpl extends RoomEvent {
  _RoomEventImpl({
    required int roomId,
    required String eventType,
    required String payloadJson,
    required String actorName,
    required DateTime timestamp,
  }) : super._(
         roomId: roomId,
         eventType: eventType,
         payloadJson: payloadJson,
         actorName: actorName,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomEvent copyWith({
    int? roomId,
    String? eventType,
    String? payloadJson,
    String? actorName,
    DateTime? timestamp,
  }) {
    return RoomEvent(
      roomId: roomId ?? this.roomId,
      eventType: eventType ?? this.eventType,
      payloadJson: payloadJson ?? this.payloadJson,
      actorName: actorName ?? this.actorName,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
