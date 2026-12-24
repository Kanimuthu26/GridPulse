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

abstract class EnergyTrade
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EnergyTrade._({
    this.id,
    required this.sellerName,
    required this.buyerName,
    required this.kwhTransferred,
    required this.pricePerKwh,
    required this.co2SavedKg,
    required this.timestamp,
  });

  factory EnergyTrade({
    int? id,
    required String sellerName,
    required String buyerName,
    required double kwhTransferred,
    required double pricePerKwh,
    required double co2SavedKg,
    required DateTime timestamp,
  }) = _EnergyTradeImpl;

  factory EnergyTrade.fromJson(Map<String, dynamic> jsonSerialization) {
    return EnergyTrade(
      id: jsonSerialization['id'] as int?,
      sellerName: jsonSerialization['sellerName'] as String,
      buyerName: jsonSerialization['buyerName'] as String,
      kwhTransferred: (jsonSerialization['kwhTransferred'] as num).toDouble(),
      pricePerKwh: (jsonSerialization['pricePerKwh'] as num).toDouble(),
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String sellerName;

  String buyerName;

  double kwhTransferred;

  double pricePerKwh;

  double co2SavedKg;

  DateTime timestamp;

  /// Returns a shallow copy of this [EnergyTrade]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EnergyTrade copyWith({
    int? id,
    String? sellerName,
    String? buyerName,
    double? kwhTransferred,
    double? pricePerKwh,
    double? co2SavedKg,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EnergyTrade',
      if (id != null) 'id': id,
      'sellerName': sellerName,
      'buyerName': buyerName,
      'kwhTransferred': kwhTransferred,
      'pricePerKwh': pricePerKwh,
      'co2SavedKg': co2SavedKg,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EnergyTrade',
      if (id != null) 'id': id,
      'sellerName': sellerName,
      'buyerName': buyerName,
      'kwhTransferred': kwhTransferred,
      'pricePerKwh': pricePerKwh,
      'co2SavedKg': co2SavedKg,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EnergyTradeImpl extends EnergyTrade {
  _EnergyTradeImpl({
    int? id,
    required String sellerName,
    required String buyerName,
    required double kwhTransferred,
    required double pricePerKwh,
    required double co2SavedKg,
    required DateTime timestamp,
  }) : super._(
         id: id,
         sellerName: sellerName,
         buyerName: buyerName,
         kwhTransferred: kwhTransferred,
         pricePerKwh: pricePerKwh,
         co2SavedKg: co2SavedKg,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [EnergyTrade]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EnergyTrade copyWith({
    Object? id = _Undefined,
    String? sellerName,
    String? buyerName,
    double? kwhTransferred,
    double? pricePerKwh,
    double? co2SavedKg,
    DateTime? timestamp,
  }) {
    return EnergyTrade(
      id: id is int? ? id : this.id,
      sellerName: sellerName ?? this.sellerName,
      buyerName: buyerName ?? this.buyerName,
      kwhTransferred: kwhTransferred ?? this.kwhTransferred,
      pricePerKwh: pricePerKwh ?? this.pricePerKwh,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
