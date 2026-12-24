/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'energy_trade.dart' as _iwpjicgb;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'grid_node.dart' as _ixhnbms8;
import 'grid_state.dart' as _i7zmlmy4;
import 'vpp_snapshot.dart' as _im31p7rw;
export 'energy_trade.dart';
export 'greetings/greeting.dart';
export 'grid_node.dart';
export 'grid_state.dart';
export 'vpp_snapshot.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iwpjicgb.EnergyTrade>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ixhnbms8.GridNode>,
          _is.getType<_i7zmlmy4.GridState>,
          _is.getType<_im31p7rw.VppSnapshot>,
          _is.getType<_iwpjicgb.EnergyTrade?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ixhnbms8.GridNode?>,
          _is.getType<_i7zmlmy4.GridState?>,
          _is.getType<_im31p7rw.VppSnapshot?>,
          _is.getType<List<_ixhnbms8.GridNode>>,
          _is.getType<List<_iwpjicgb.EnergyTrade>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'EnergyTrade',
          'Greeting',
          'GridNode',
          'GridState',
          'VppSnapshot',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'energy_trade',
      dartName: 'EnergyTrade',
      schema: 'public',
      module: 'gridpulse_vpp',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sellerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'buyerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kwhTransferred',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pricePerKwh',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'co2SavedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'timestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'grid_node',
      dartName: 'GridNode',
      schema: 'public',
      module: 'gridpulse_vpp',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nodeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentGenerationKw',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'currentLoadKw',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'batteryPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'greenCredits',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'grid_state',
      dartName: 'GridState',
      schema: 'public',
      module: 'gridpulse_vpp',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'scenarioName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentTariff',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'gridFrequencyHz',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalCo2SavedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iwpjicgb.EnergyTrade) {
      return _iwpjicgb.EnergyTrade.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ixhnbms8.GridNode) {
      return _ixhnbms8.GridNode.fromJson(data) as T;
    }
    if (t == _i7zmlmy4.GridState) {
      return _i7zmlmy4.GridState.fromJson(data) as T;
    }
    if (t == _im31p7rw.VppSnapshot) {
      return _im31p7rw.VppSnapshot.fromJson(data) as T;
    }
    if (t == _is.getType<_iwpjicgb.EnergyTrade?>()) {
      return (data != null ? _iwpjicgb.EnergyTrade.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixhnbms8.GridNode?>()) {
      return (data != null ? _ixhnbms8.GridNode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7zmlmy4.GridState?>()) {
      return (data != null ? _i7zmlmy4.GridState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_im31p7rw.VppSnapshot?>()) {
      return (data != null ? _im31p7rw.VppSnapshot.fromJson(data) : null) as T;
    }
    if (t == List<_ixhnbms8.GridNode>) {
      return (data as List)
              .map((e) => deserialize<_ixhnbms8.GridNode>(e))
              .toList()
          as T;
    }
    if (t == List<_iwpjicgb.EnergyTrade>) {
      return (data as List)
              .map((e) => deserialize<_iwpjicgb.EnergyTrade>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iwpjicgb.EnergyTrade => 'EnergyTrade',
      _izw8z7ou.Greeting => 'Greeting',
      _ixhnbms8.GridNode => 'GridNode',
      _i7zmlmy4.GridState => 'GridState',
      _im31p7rw.VppSnapshot => 'VppSnapshot',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'gridpulse_vpp.',
        '',
      );
    }

    switch (data) {
      case _iwpjicgb.EnergyTrade():
        return 'EnergyTrade';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ixhnbms8.GridNode():
        return 'GridNode';
      case _i7zmlmy4.GridState():
        return 'GridState';
      case _im31p7rw.VppSnapshot():
        return 'VppSnapshot';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'EnergyTrade') {
      return deserialize<_iwpjicgb.EnergyTrade>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'GridNode') {
      return deserialize<_ixhnbms8.GridNode>(data['data']);
    }
    if (dataClassName == 'GridState') {
      return deserialize<_i7zmlmy4.GridState>(data['data']);
    }
    if (dataClassName == 'VppSnapshot') {
      return deserialize<_im31p7rw.VppSnapshot>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('gridpulse_vpp', this);
    _iacs.Protocol().registerHostProtocol('gridpulse_vpp', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iwpjicgb.EnergyTrade:
        return _iwpjicgb.EnergyTrade.t;
      case _ixhnbms8.GridNode:
        return _ixhnbms8.GridNode.t;
      case _i7zmlmy4.GridState:
        return _i7zmlmy4.GridState.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'gridpulse_vpp';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
