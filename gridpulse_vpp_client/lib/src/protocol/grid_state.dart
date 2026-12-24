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

abstract class GridState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GridState._({
    this.id,
    required this.scenarioName,
    required this.currentTariff,
    required this.gridFrequencyHz,
    required this.totalCo2SavedKg,
  });

  factory GridState({
    int? id,
    required String scenarioName,
    required double currentTariff,
    required double gridFrequencyHz,
    required double totalCo2SavedKg,
  }) = _GridStateImpl;

  factory GridState.fromJson(Map<String, dynamic> jsonSerialization) {
    return GridState(
      id: jsonSerialization['id'] as int?,
      scenarioName: jsonSerialization['scenarioName'] as String,
      currentTariff: (jsonSerialization['currentTariff'] as num).toDouble(),
      gridFrequencyHz: (jsonSerialization['gridFrequencyHz'] as num).toDouble(),
      totalCo2SavedKg: (jsonSerialization['totalCo2SavedKg'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String scenarioName;

  double currentTariff;

  double gridFrequencyHz;

  double totalCo2SavedKg;

  /// Returns a shallow copy of this [GridState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GridState copyWith({
    int? id,
    String? scenarioName,
    double? currentTariff,
    double? gridFrequencyHz,
    double? totalCo2SavedKg,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GridState',
      if (id != null) 'id': id,
      'scenarioName': scenarioName,
      'currentTariff': currentTariff,
      'gridFrequencyHz': gridFrequencyHz,
      'totalCo2SavedKg': totalCo2SavedKg,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GridState',
      if (id != null) 'id': id,
      'scenarioName': scenarioName,
      'currentTariff': currentTariff,
      'gridFrequencyHz': gridFrequencyHz,
      'totalCo2SavedKg': totalCo2SavedKg,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GridStateImpl extends GridState {
  _GridStateImpl({
    int? id,
    required String scenarioName,
    required double currentTariff,
    required double gridFrequencyHz,
    required double totalCo2SavedKg,
  }) : super._(
         id: id,
         scenarioName: scenarioName,
         currentTariff: currentTariff,
         gridFrequencyHz: gridFrequencyHz,
         totalCo2SavedKg: totalCo2SavedKg,
       );

  /// Returns a shallow copy of this [GridState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GridState copyWith({
    Object? id = _Undefined,
    String? scenarioName,
    double? currentTariff,
    double? gridFrequencyHz,
    double? totalCo2SavedKg,
  }) {
    return GridState(
      id: id is int? ? id : this.id,
      scenarioName: scenarioName ?? this.scenarioName,
      currentTariff: currentTariff ?? this.currentTariff,
      gridFrequencyHz: gridFrequencyHz ?? this.gridFrequencyHz,
      totalCo2SavedKg: totalCo2SavedKg ?? this.totalCo2SavedKg,
    );
  }
}
