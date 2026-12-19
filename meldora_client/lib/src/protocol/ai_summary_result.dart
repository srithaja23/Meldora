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
import 'package:meldora_client/src/protocol/protocol.dart' as _i473bl17;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class AiSummaryResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiSummaryResult._({
    required this.available,
    required this.message,
    this.summary,
    required this.extractedIdeas,
    required this.suggestedTasks,
  });

  factory AiSummaryResult({
    required bool available,
    required String message,
    String? summary,
    required List<String> extractedIdeas,
    required List<String> suggestedTasks,
  }) = _AiSummaryResultImpl;

  factory AiSummaryResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiSummaryResult(
      available: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['available'],
      ),
      message: jsonSerialization['message'] as String,
      summary: jsonSerialization['summary'] as String?,
      extractedIdeas: _i473bl17.Protocol().deserialize<List<String>>(
        jsonSerialization['extractedIdeas'],
      ),
      suggestedTasks: _i473bl17.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedTasks'],
      ),
    );
  }

  bool available;

  String message;

  String? summary;

  List<String> extractedIdeas;

  List<String> suggestedTasks;

  /// Returns a shallow copy of this [AiSummaryResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiSummaryResult copyWith({
    bool? available,
    String? message,
    String? summary,
    List<String>? extractedIdeas,
    List<String>? suggestedTasks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiSummaryResult',
      'available': available,
      'message': message,
      if (summary != null) 'summary': summary,
      'extractedIdeas': extractedIdeas.toJson(),
      'suggestedTasks': suggestedTasks.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiSummaryResult',
      'available': available,
      'message': message,
      if (summary != null) 'summary': summary,
      'extractedIdeas': extractedIdeas.toJson(),
      'suggestedTasks': suggestedTasks.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AiSummaryResultImpl extends AiSummaryResult {
  _AiSummaryResultImpl({
    required bool available,
    required String message,
    String? summary,
    required List<String> extractedIdeas,
    required List<String> suggestedTasks,
  }) : super._(
         available: available,
         message: message,
         summary: summary,
         extractedIdeas: extractedIdeas,
         suggestedTasks: suggestedTasks,
       );

  /// Returns a shallow copy of this [AiSummaryResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiSummaryResult copyWith({
    bool? available,
    String? message,
    Object? summary = _Undefined,
    List<String>? extractedIdeas,
    List<String>? suggestedTasks,
  }) {
    return AiSummaryResult(
      available: available ?? this.available,
      message: message ?? this.message,
      summary: summary is String? ? summary : this.summary,
      extractedIdeas:
          extractedIdeas ?? this.extractedIdeas.map((e0) => e0).toList(),
      suggestedTasks:
          suggestedTasks ?? this.suggestedTasks.map((e0) => e0).toList(),
    );
  }
}
