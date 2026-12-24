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
import 'package:gridpulse_vpp_client/src/protocol/protocol.dart' as _ixcc4bo8;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'energy_trade.dart' as _iwpjicgb;
import 'grid_node.dart' as _ixhnbms8;
import 'grid_state.dart' as _i7zmlmy4;

abstract class VppSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VppSnapshot._({
    required this.gridState,
    required this.nodes,
    required this.recentTrades,
    required this.updatedAt,
  });

  factory VppSnapshot({
    required _i7zmlmy4.GridState gridState,
    required List<_ixhnbms8.GridNode> nodes,
    required List<_iwpjicgb.EnergyTrade> recentTrades,
    required DateTime updatedAt,
  }) = _VppSnapshotImpl;

  factory VppSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return VppSnapshot(
      gridState: _ixcc4bo8.Protocol().deserialize<_i7zmlmy4.GridState>(
        jsonSerialization['gridState'],
      ),
      nodes: _ixcc4bo8.Protocol().deserialize<List<_ixhnbms8.GridNode>>(
        jsonSerialization['nodes'],
      ),
      recentTrades: _ixcc4bo8.Protocol()
          .deserialize<List<_iwpjicgb.EnergyTrade>>(
            jsonSerialization['recentTrades'],
          ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  _i7zmlmy4.GridState gridState;

  List<_ixhnbms8.GridNode> nodes;

  List<_iwpjicgb.EnergyTrade> recentTrades;

  DateTime updatedAt;

  /// Returns a shallow copy of this [VppSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VppSnapshot copyWith({
    _i7zmlmy4.GridState? gridState,
    List<_ixhnbms8.GridNode>? nodes,
    List<_iwpjicgb.EnergyTrade>? recentTrades,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VppSnapshot',
      'gridState': gridState.toJson(),
      'nodes': nodes.toJson(valueToJson: (v) => v.toJson()),
      'recentTrades': recentTrades.toJson(valueToJson: (v) => v.toJson()),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VppSnapshot',
      'gridState': gridState.toJsonForProtocol(),
      'nodes': nodes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recentTrades': recentTrades.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _VppSnapshotImpl extends VppSnapshot {
  _VppSnapshotImpl({
    required _i7zmlmy4.GridState gridState,
    required List<_ixhnbms8.GridNode> nodes,
    required List<_iwpjicgb.EnergyTrade> recentTrades,
    required DateTime updatedAt,
  }) : super._(
         gridState: gridState,
         nodes: nodes,
         recentTrades: recentTrades,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VppSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VppSnapshot copyWith({
    _i7zmlmy4.GridState? gridState,
    List<_ixhnbms8.GridNode>? nodes,
    List<_iwpjicgb.EnergyTrade>? recentTrades,
    DateTime? updatedAt,
  }) {
    return VppSnapshot(
      gridState: gridState ?? this.gridState.copyWith(),
      nodes: nodes ?? this.nodes.map((e0) => e0.copyWith()).toList(),
      recentTrades:
          recentTrades ?? this.recentTrades.map((e0) => e0.copyWith()).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
