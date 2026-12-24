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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class EnergyTrade
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      timestamp: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  static final t = EnergyTradeTable();

  static const db = EnergyTradeRepository._();

  @override
  int? id;

  String sellerName;

  String buyerName;

  double kwhTransferred;

  double pricePerKwh;

  double co2SavedKg;

  DateTime timestamp;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EnergyTrade]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static EnergyTradeInclude include() {
    return EnergyTradeInclude._();
  }

  static EnergyTradeIncludeList includeList({
    _is.WhereExpressionBuilder<EnergyTradeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    EnergyTradeInclude? include,
  }) {
    return EnergyTradeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class EnergyTradeUpdateTable extends _is.UpdateTable<EnergyTradeTable> {
  EnergyTradeUpdateTable(super.table);

  _is.ColumnValue<String, String> sellerName(String value) => _is.ColumnValue(
    table.sellerName,
    value,
  );

  _is.ColumnValue<String, String> buyerName(String value) => _is.ColumnValue(
    table.buyerName,
    value,
  );

  _is.ColumnValue<double, double> kwhTransferred(double value) =>
      _is.ColumnValue(
        table.kwhTransferred,
        value,
      );

  _is.ColumnValue<double, double> pricePerKwh(double value) => _is.ColumnValue(
    table.pricePerKwh,
    value,
  );

  _is.ColumnValue<double, double> co2SavedKg(double value) => _is.ColumnValue(
    table.co2SavedKg,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> timestamp(DateTime value) =>
      _is.ColumnValue(
        table.timestamp,
        value,
      );
}

class EnergyTradeTable extends _is.Table<int?> {
  EnergyTradeTable({super.tableRelation}) : super(tableName: 'energy_trade') {
    updateTable = EnergyTradeUpdateTable(this);
    sellerName = _is.ColumnString(
      'sellerName',
      this,
    );
    buyerName = _is.ColumnString(
      'buyerName',
      this,
    );
    kwhTransferred = _is.ColumnDouble(
      'kwhTransferred',
      this,
    );
    pricePerKwh = _is.ColumnDouble(
      'pricePerKwh',
      this,
    );
    co2SavedKg = _is.ColumnDouble(
      'co2SavedKg',
      this,
    );
    timestamp = _is.ColumnDateTime(
      'timestamp',
      this,
    );
  }

  late final EnergyTradeUpdateTable updateTable;

  late final _is.ColumnString sellerName;

  late final _is.ColumnString buyerName;

  late final _is.ColumnDouble kwhTransferred;

  late final _is.ColumnDouble pricePerKwh;

  late final _is.ColumnDouble co2SavedKg;

  late final _is.ColumnDateTime timestamp;

  @override
  List<_is.Column> get columns => [
    id,
    sellerName,
    buyerName,
    kwhTransferred,
    pricePerKwh,
    co2SavedKg,
    timestamp,
  ];
}

class EnergyTradeInclude extends _is.IncludeObject {
  EnergyTradeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EnergyTrade.t;
}

class EnergyTradeIncludeList extends _is.IncludeList {
  EnergyTradeIncludeList._({
    _is.WhereExpressionBuilder<EnergyTradeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EnergyTrade.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EnergyTrade.t;
}

class EnergyTradeRepository {
  const EnergyTradeRepository._();

  /// Returns a list of [EnergyTrade]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<EnergyTrade>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnergyTradeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EnergyTrade>(
      where: where?.call(EnergyTrade.t),
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EnergyTrade]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `EnergyTrade.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<EnergyTrade>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnergyTradeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EnergyTrade>(
      where: where?.call(EnergyTrade.t),
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EnergyTrade] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<EnergyTrade?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnergyTradeTable>? where,
    int? offset,
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EnergyTrade>(
      where: where?.call(EnergyTrade.t),
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EnergyTrade] by its [id] or null if no such row exists.
  Future<EnergyTrade?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EnergyTrade>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EnergyTrade]s in the list and returns the inserted rows.
  ///
  /// The returned [EnergyTrade]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnergyTrade>> insert(
    _is.DatabaseSession session,
    List<EnergyTrade> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EnergyTrade>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EnergyTrade] and returns the inserted row.
  ///
  /// The returned [EnergyTrade] will have its `id` field set.
  Future<EnergyTrade> insertRow(
    _is.DatabaseSession session,
    EnergyTrade row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EnergyTrade>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EnergyTrade]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [EnergyTrade]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnergyTrade>> upsert(
    _is.DatabaseSession session,
    List<EnergyTrade> rows, {
    required _is.ColumnSelections<EnergyTradeTable> conflictColumns,
    _is.ColumnSelections<EnergyTradeTable>? updateColumns,
    _is.WhereExpressionBuilder<EnergyTradeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EnergyTrade>(
      rows,
      conflictColumns: conflictColumns(EnergyTrade.t),
      updateColumns: updateColumns?.call(EnergyTrade.t),
      updateWhere: updateWhere?.call(EnergyTrade.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EnergyTrade] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [EnergyTrade] will have its `id` field set.
  Future<EnergyTrade?> upsertRow(
    _is.DatabaseSession session,
    EnergyTrade row, {
    required _is.ColumnSelections<EnergyTradeTable> conflictColumns,
    _is.ColumnSelections<EnergyTradeTable>? updateColumns,
    _is.WhereExpressionBuilder<EnergyTradeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EnergyTrade>(
      row,
      conflictColumns: conflictColumns(EnergyTrade.t),
      updateColumns: updateColumns?.call(EnergyTrade.t),
      updateWhere: updateWhere?.call(EnergyTrade.t),
      transaction: transaction,
    );
  }

  /// Updates all [EnergyTrade]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnergyTrade>> update(
    _is.DatabaseSession session,
    List<EnergyTrade> rows, {
    _is.ColumnSelections<EnergyTradeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EnergyTrade>(
      rows,
      columns: columns?.call(EnergyTrade.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EnergyTrade]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EnergyTrade> updateRow(
    _is.DatabaseSession session,
    EnergyTrade row, {
    _is.ColumnSelections<EnergyTradeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EnergyTrade>(
      row,
      columns: columns?.call(EnergyTrade.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EnergyTrade] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EnergyTrade?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EnergyTradeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EnergyTrade>(
      id,
      columnValues: columnValues(EnergyTrade.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EnergyTrade]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnergyTrade>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EnergyTradeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EnergyTradeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EnergyTrade>(
      columnValues: columnValues(EnergyTrade.t.updateTable),
      where: where(EnergyTrade.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EnergyTrade]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnergyTrade>> delete(
    _is.DatabaseSession session,
    List<EnergyTrade> rows, {
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EnergyTrade>(
      rows,
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EnergyTrade].
  Future<EnergyTrade> deleteRow(
    _is.DatabaseSession session,
    EnergyTrade row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EnergyTrade>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnergyTrade>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EnergyTradeTable> where,
    _is.OrderByBuilder<EnergyTradeTable>? orderBy,
    _is.OrderByListBuilder<EnergyTradeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EnergyTrade>(
      where: where(EnergyTrade.t),
      orderBy: orderBy?.call(EnergyTrade.t),
      orderByList: orderByList?.call(EnergyTrade.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnergyTradeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EnergyTrade>(
      where: where?.call(EnergyTrade.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EnergyTrade] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EnergyTradeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EnergyTrade>(
      where: where(EnergyTrade.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
