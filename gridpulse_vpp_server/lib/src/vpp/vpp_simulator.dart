import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class VppSimulator {
  static const tickInterval = Duration(seconds: 3);
  static const _simulatedHoursPerTick = 0.25;
  static const _co2KgPerKwh = 0.72;

  static const scenarios = <String, _Scenario>{
    'Normal Sunny Day': _Scenario(
      solarMultiplier: 1,
      loadMultiplier: 1,
      tariff: 8.5,
    ),
    'Afternoon Solar Surge': _Scenario(
      solarMultiplier: 1.8,
      loadMultiplier: 0.95,
      tariff: 6.2,
    ),
    'Monsoon Cloud Cover': _Scenario(
      solarMultiplier: 0.28,
      loadMultiplier: 1.05,
      tariff: 12.5,
    ),
    '7 PM Peak Grid Stress': _Scenario(
      solarMultiplier: 0.12,
      loadMultiplier: 1.35,
      tariff: 18,
    ),
  };

  static const _seedNodes = <_NodeSeed>[
    _NodeSeed(
      name: 'Sunrise Homes',
      type: 'solar_prosumer',
      generationKw: 24,
      loadKw: 5,
      batteryPercent: 73,
    ),
    _NodeSeed(
      name: 'Community Solar Farm',
      type: 'solar_prosumer',
      generationKw: 62,
      loadKw: 9,
      batteryPercent: 60,
    ),
    _NodeSeed(
      name: 'Rooftop Cooperative',
      type: 'solar_prosumer',
      generationKw: 17,
      loadKw: 4,
      batteryPercent: 84,
    ),
    _NodeSeed(
      name: 'Riverside Battery Hub',
      type: 'battery_hub',
      generationKw: 0,
      loadKw: 3,
      batteryPercent: 72,
    ),
    _NodeSeed(
      name: 'Eastside Textile Factory',
      type: 'factory_consumer',
      generationKw: 0,
      loadKw: 39,
      batteryPercent: 28,
    ),
    _NodeSeed(
      name: 'Central Clinic',
      type: 'clinic_critical',
      generationKw: 0,
      loadKw: 17,
      batteryPercent: 65,
    ),
    _NodeSeed(
      name: 'Market District',
      type: 'factory_consumer',
      generationKw: 0,
      loadKw: 25,
      batteryPercent: 48,
    ),
    _NodeSeed(
      name: 'Water Treatment Plant',
      type: 'clinic_critical',
      generationKw: 0,
      loadKw: 18,
      batteryPercent: 57,
    ),
  ];

  static Future<void>? _seedInFlight;
  static Future<VppSnapshot>? _tickInFlight;
  static DateTime? _lastTickAt;
  static int _tickCount = 0;

  static Future<void> ensureSeeded(Session session) async {
    final activeSeed = _seedInFlight;
    if (activeSeed != null) {
      await activeSeed;
      return;
    }

    final seedFuture = _seedDatabase(session);
    _seedInFlight = seedFuture;
    try {
      await seedFuture;
    } finally {
      if (identical(_seedInFlight, seedFuture)) {
        _seedInFlight = null;
      }
    }
  }

  static Future<VppSnapshot> advance(
    Session session, {
    bool force = false,
  }) async {
    await ensureSeeded(session);

    final activeTick = _tickInFlight;
    if (activeTick != null) {
      return activeTick;
    }

    final now = DateTime.now();
    if (!force &&
        _lastTickAt != null &&
        now.difference(_lastTickAt!) < tickInterval) {
      return _readSnapshot(session);
    }

    final tickFuture = _advanceTick(session);
    _tickInFlight = tickFuture;
    try {
      final snapshot = await tickFuture;
      _lastTickAt = DateTime.now();
      return snapshot;
    } finally {
      if (identical(_tickInFlight, tickFuture)) {
        _tickInFlight = null;
      }
    }
  }

  static Future<void> setScenario(Session session, String scenario) async {
    final selected = scenarios[scenario];
    if (selected == null) {
      throw ArgumentError.value(
        scenario,
        'scenario',
        'Choose one of: ${scenarios.keys.join(', ')}',
      );
    }

    await ensureSeeded(session);
    await session.db.transaction((transaction) async {
      final state = await GridState.db.findFirstRow(
        session,
        orderBy: (table) => table.id,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (state == null) {
        throw StateError('Grid state was not seeded.');
      }
      await GridState.db.updateRow(
        session,
        state.copyWith(
          scenarioName: scenario,
          currentTariff: selected.tariff,
        ),
        transaction: transaction,
      );
    });

    _lastTickAt = null;
  }

  static Future<void> _seedDatabase(Session session) async {
    await session.db.transaction((transaction) async {
      final nodes = await GridNode.db.find(session, transaction: transaction);
      if (nodes.isEmpty) {
        await GridNode.db.insert(
          session,
          _seedNodes
              .map(
                (node) => GridNode(
                  name: node.name,
                  nodeType: node.type,
                  currentGenerationKw: node.generationKw,
                  currentLoadKw: node.loadKw,
                  batteryPercent: node.batteryPercent,
                  greenCredits: 0,
                ),
              )
              .toList(),
          transaction: transaction,
        );
      }

      final state = await GridState.db.findFirstRow(
        session,
        transaction: transaction,
      );
      if (state == null) {
        await GridState.db.insertRow(
          session,
          GridState(
            scenarioName: 'Normal Sunny Day',
            currentTariff: scenarios['Normal Sunny Day']!.tariff,
            gridFrequencyHz: 50,
            totalCo2SavedKg: 0,
          ),
          transaction: transaction,
        );
      }
    });
  }

  static Future<VppSnapshot> _advanceTick(Session session) async {
    final now = DateTime.now().toUtc();
    late GridState updatedState;
    late List<GridNode> updatedNodes;

    await session.db.transaction((transaction) async {
      final state = await GridState.db.findFirstRow(
        session,
        orderBy: (table) => table.id,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (state == null) {
        throw StateError('Grid state was not seeded.');
      }

      final scenario = scenarios[state.scenarioName];
      if (scenario == null) {
        throw StateError('Unknown persisted scenario: ${state.scenarioName}');
      }

      final storedNodes = await GridNode.db.find(
        session,
        orderBy: (table) => table.id,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      final solarPulse = 0.92 + (_tickCount % 5) * 0.04;
      _tickCount++;
      final nodeSeeds = {for (final seed in _seedNodes) seed.name: seed};
      updatedNodes = [];

      for (final node in storedNodes) {
        final seed = nodeSeeds[node.name];
        if (seed == null) {
          updatedNodes.add(node);
          continue;
        }

        var generation =
            seed.generationKw *
            scenario.solarMultiplier *
            (seed.generationKw == 0 ? 1 : solarPulse);
        var load = seed.loadKw * scenario.loadMultiplier;
        var battery = node.batteryPercent;

        if (seed.type == 'battery_hub') {
          if (scenario.solarMultiplier > 1.2 && battery < 95) {
            final chargeKw = math.min(7, (95 - battery) * 0.5);
            load += chargeKw;
            battery = math.min(100, battery + 0.25);
          } else if (scenario.solarMultiplier < 0.7 && battery > 18) {
            generation = math.min(12, seed.loadKw * 0.4 + 8);
            battery = math.max(10, battery - 0.65);
          }
        }

        updatedNodes.add(
          node.copyWith(
            currentGenerationKw: generation,
            currentLoadKw: load,
            batteryPercent: battery,
          ),
        );
      }

      final suppliers = <_PowerPool>[];
      final buyers = <_PowerPool>[];
      for (final node in updatedNodes) {
        final netPower = node.currentGenerationKw - node.currentLoadKw;
        if (netPower > 0) {
          suppliers.add(_PowerPool(node, netPower));
        } else if (netPower < 0) {
          buyers.add(_PowerPool(node, -netPower));
        }
      }

      buyers.sort((a, b) {
        final aIsCritical = a.node.nodeType == 'clinic_critical';
        final bIsCritical = b.node.nodeType == 'clinic_critical';
        if (aIsCritical != bIsCritical) {
          return aIsCritical ? -1 : 1;
        }
        return b.remainingKw.compareTo(a.remainingKw);
      });

      final trades = <EnergyTrade>[];
      for (final buyer in buyers) {
        for (final supplier in suppliers) {
          if (buyer.remainingKw <= 0.001) break;
          if (supplier.remainingKw <= 0.001) continue;

          final transferredKw = math.min(
            buyer.remainingKw,
            supplier.remainingKw,
          );
          final transferredKwh = transferredKw * _simulatedHoursPerTick;
          if (transferredKwh < 0.01) continue;

          buyer.remainingKw -= transferredKw;
          supplier.remainingKw -= transferredKw;
          final sellerIndex = updatedNodes.indexWhere(
            (node) => node.id == supplier.node.id,
          );
          if (sellerIndex >= 0) {
            final seller = updatedNodes[sellerIndex];
            updatedNodes[sellerIndex] = seller.copyWith(
              greenCredits: seller.greenCredits + transferredKwh,
            );
          }
          trades.add(
            EnergyTrade(
              sellerName: supplier.node.name,
              buyerName: buyer.node.name,
              kwhTransferred: transferredKwh,
              pricePerKwh: scenario.tariff,
              co2SavedKg: transferredKwh * _co2KgPerKwh,
              timestamp: now,
            ),
          );
        }
      }

      final totalSupply = updatedNodes.fold<double>(
        0,
        (sum, node) => sum + node.currentGenerationKw,
      );
      final totalLoad = updatedNodes.fold<double>(
        0,
        (sum, node) => sum + node.currentLoadKw,
      );
      final imbalanceKw = totalSupply - totalLoad;
      final frequency = (50 + imbalanceKw * 0.002).clamp(49.5, 50.5);
      final co2Saved = trades.fold<double>(
        0,
        (sum, trade) => sum + trade.co2SavedKg,
      );
      updatedState = state.copyWith(
        currentTariff: scenario.tariff,
        gridFrequencyHz: frequency,
        totalCo2SavedKg: state.totalCo2SavedKg + co2Saved,
      );

      for (final node in updatedNodes) {
        await GridNode.db.updateRow(session, node, transaction: transaction);
      }
      await GridState.db.updateRow(
        session,
        updatedState,
        transaction: transaction,
      );
      if (trades.isNotEmpty) {
        await EnergyTrade.db.insert(session, trades, transaction: transaction);
      }
    });

    return _snapshotFromRows(session, updatedState, updatedNodes);
  }

  static Future<VppSnapshot> _readSnapshot(Session session) async {
    final state = await GridState.db.findFirstRow(
      session,
      orderBy: (table) => table.id,
    );
    if (state == null) {
      throw StateError('Grid state was not seeded.');
    }
    final nodes = await GridNode.db.find(
      session,
      orderBy: (table) => table.id,
    );
    return _snapshotFromRows(session, state, nodes);
  }

  static Future<VppSnapshot> _snapshotFromRows(
    Session session,
    GridState state,
    List<GridNode> nodes,
  ) async {
    final recentTrades = await EnergyTrade.db.find(
      session,
      orderBy: (table) => table.timestamp.desc(),
      limit: 30,
    );
    return VppSnapshot(
      gridState: state,
      nodes: nodes,
      recentTrades: recentTrades,
      updatedAt: DateTime.now().toUtc(),
    );
  }
}

class _Scenario {
  const _Scenario({
    required this.solarMultiplier,
    required this.loadMultiplier,
    required this.tariff,
  });

  final double solarMultiplier;
  final double loadMultiplier;
  final double tariff;
}

class _NodeSeed {
  const _NodeSeed({
    required this.name,
    required this.type,
    required this.generationKw,
    required this.loadKw,
    required this.batteryPercent,
  });

  final String name;
  final String type;
  final double generationKw;
  final double loadKw;
  final double batteryPercent;
}

class _PowerPool {
  _PowerPool(this.node, this.remainingKw);

  final GridNode node;
  double remainingKw;
}
