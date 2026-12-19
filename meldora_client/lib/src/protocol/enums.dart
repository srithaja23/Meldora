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

enum OrgRole implements _isc.SerializableModel {
  administrator,
  manager,
  teamLead,
  employee,
  guest;

  static OrgRole fromJson(String name) {
    switch (name) {
      case 'administrator':
        return OrgRole.administrator;
      case 'manager':
        return OrgRole.manager;
      case 'teamLead':
        return OrgRole.teamLead;
      case 'employee':
        return OrgRole.employee;
      case 'guest':
        return OrgRole.guest;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "OrgRole"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
