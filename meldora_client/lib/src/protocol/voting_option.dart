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

abstract class VotingOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VotingOption._({
    this.id,
    required this.votingSessionId,
    this.ideaId,
    required this.label,
    this.description,
    int? voteCount,
    int? displayOrder,
  }) : voteCount = voteCount ?? 0,
       displayOrder = displayOrder ?? 0;

  factory VotingOption({
    int? id,
    required int votingSessionId,
    int? ideaId,
    required String label,
    String? description,
    int? voteCount,
    int? displayOrder,
  }) = _VotingOptionImpl;

  factory VotingOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return VotingOption(
      id: jsonSerialization['id'] as int?,
      votingSessionId: jsonSerialization['votingSessionId'] as int,
      ideaId: jsonSerialization['ideaId'] as int?,
      label: jsonSerialization['label'] as String,
      description: jsonSerialization['description'] as String?,
      voteCount: jsonSerialization['voteCount'] as int?,
      displayOrder: jsonSerialization['displayOrder'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int votingSessionId;

  int? ideaId;

  String label;

  String? description;

  int voteCount;

  int displayOrder;

  /// Returns a shallow copy of this [VotingOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VotingOption copyWith({
    int? id,
    int? votingSessionId,
    int? ideaId,
    String? label,
    String? description,
    int? voteCount,
    int? displayOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VotingOption',
      if (id != null) 'id': id,
      'votingSessionId': votingSessionId,
      if (ideaId != null) 'ideaId': ideaId,
      'label': label,
      if (description != null) 'description': description,
      'voteCount': voteCount,
      'displayOrder': displayOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VotingOption',
      if (id != null) 'id': id,
      'votingSessionId': votingSessionId,
      if (ideaId != null) 'ideaId': ideaId,
      'label': label,
      if (description != null) 'description': description,
      'voteCount': voteCount,
      'displayOrder': displayOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VotingOptionImpl extends VotingOption {
  _VotingOptionImpl({
    int? id,
    required int votingSessionId,
    int? ideaId,
    required String label,
    String? description,
    int? voteCount,
    int? displayOrder,
  }) : super._(
         id: id,
         votingSessionId: votingSessionId,
         ideaId: ideaId,
         label: label,
         description: description,
         voteCount: voteCount,
         displayOrder: displayOrder,
       );

  /// Returns a shallow copy of this [VotingOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VotingOption copyWith({
    Object? id = _Undefined,
    int? votingSessionId,
    Object? ideaId = _Undefined,
    String? label,
    Object? description = _Undefined,
    int? voteCount,
    int? displayOrder,
  }) {
    return VotingOption(
      id: id is int? ? id : this.id,
      votingSessionId: votingSessionId ?? this.votingSessionId,
      ideaId: ideaId is int? ? ideaId : this.ideaId,
      label: label ?? this.label,
      description: description is String? ? description : this.description,
      voteCount: voteCount ?? this.voteCount,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }
}
