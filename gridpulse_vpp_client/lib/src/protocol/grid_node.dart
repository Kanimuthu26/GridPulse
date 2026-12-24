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

abstract class GridNode
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GridNode._({
    this.id,
    required this.name,
    required this.nodeType,
    required this.currentGenerationKw,
    required this.currentLoadKw,
    required this.batteryPercent,
    required this.greenCredits,
  });

  factory GridNode({
    int? id,
    required String name,
    required String nodeType,
    required double currentGenerationKw,
    required double currentLoadKw,
    required double batteryPercent,
    required double greenCredits,
  }) = _GridNodeImpl;

  factory GridNode.fromJson(Map<String, dynamic> jsonSerialization) {
    return GridNode(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      nodeType: jsonSerialization['nodeType'] as String,
      currentGenerationKw: (jsonSerialization['currentGenerationKw'] as num)
          .toDouble(),
      currentLoadKw: (jsonSerialization['currentLoadKw'] as num).toDouble(),
      batteryPercent: (jsonSerialization['batteryPercent'] as num).toDouble(),
      greenCredits: (jsonSerialization['greenCredits'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String nodeType;

  double currentGenerationKw;

  double currentLoadKw;

  double batteryPercent;

  double greenCredits;

  /// Returns a shallow copy of this [GridNode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GridNode copyWith({
    int? id,
    String? name,
    String? nodeType,
    double? currentGenerationKw,
    double? currentLoadKw,
    double? batteryPercent,
    double? greenCredits,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GridNode',
      if (id != null) 'id': id,
      'name': name,
      'nodeType': nodeType,
      'currentGenerationKw': currentGenerationKw,
      'currentLoadKw': currentLoadKw,
      'batteryPercent': batteryPercent,
      'greenCredits': greenCredits,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GridNode',
      if (id != null) 'id': id,
      'name': name,
      'nodeType': nodeType,
      'currentGenerationKw': currentGenerationKw,
      'currentLoadKw': currentLoadKw,
      'batteryPercent': batteryPercent,
      'greenCredits': greenCredits,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GridNodeImpl extends GridNode {
  _GridNodeImpl({
    int? id,
    required String name,
    required String nodeType,
    required double currentGenerationKw,
    required double currentLoadKw,
    required double batteryPercent,
    required double greenCredits,
  }) : super._(
         id: id,
         name: name,
         nodeType: nodeType,
         currentGenerationKw: currentGenerationKw,
         currentLoadKw: currentLoadKw,
         batteryPercent: batteryPercent,
         greenCredits: greenCredits,
       );

  /// Returns a shallow copy of this [GridNode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GridNode copyWith({
    Object? id = _Undefined,
    String? name,
    String? nodeType,
    double? currentGenerationKw,
    double? currentLoadKw,
    double? batteryPercent,
    double? greenCredits,
  }) {
    return GridNode(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      nodeType: nodeType ?? this.nodeType,
      currentGenerationKw: currentGenerationKw ?? this.currentGenerationKw,
      currentLoadKw: currentLoadKw ?? this.currentLoadKw,
      batteryPercent: batteryPercent ?? this.batteryPercent,
      greenCredits: greenCredits ?? this.greenCredits,
    );
  }
}
