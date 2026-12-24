import 'dart:async';
import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:gridpulse_vpp_client/gridpulse_vpp_client.dart';

import '../client.dart';

typedef SnapshotLoader = Future<VppSnapshot> Function();
typedef SnapshotStreamFactory = Stream<VppSnapshot> Function();
typedef ScenarioTrigger = Future<VppSnapshot> Function(String scenario);

const _accent = Color(0xFF52E0B8);
const _muted = Color(0xFF91A2B8);
const _panel = Color(0xFF111D2B);
const _panelBorder = Color(0xFF203047);
const _scenarios = [
  'Normal Sunny Day',
  'Afternoon Solar Surge',
  'Monsoon Cloud Cover',
  '7 PM Peak Grid Stress',
];

class ControlRoomDashboard extends StatefulWidget {
  const ControlRoomDashboard({
    super.key,
    this.loadSnapshot,
    this.watchTelemetry,
    this.triggerScenario,
  });

  final SnapshotLoader? loadSnapshot;
  final SnapshotStreamFactory? watchTelemetry;
  final ScenarioTrigger? triggerScenario;

  @override
  State<ControlRoomDashboard> createState() => _ControlRoomDashboardState();
}

class _ControlRoomDashboardState extends State<ControlRoomDashboard> {
  VppSnapshot? _snapshot;
  String? _loadError;
  String? _streamError;
  String? _actionError;
  String? _pendingScenario;
  StreamSubscription<VppSnapshot>? _subscription;

  @override
  void initState() {
    super.initState();
    unawaited(_loadInitialSnapshot());
    _startTelemetry();
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  Future<VppSnapshot> _load() =>
      widget.loadSnapshot?.call() ?? client.vpp.getSnapshot();

  Stream<VppSnapshot> _watch() =>
      widget.watchTelemetry?.call() ?? client.vpp.watchGrid();

  Future<VppSnapshot> _trigger(String scenario) =>
      widget.triggerScenario?.call(scenario) ??
      client.vpp.triggerScenario(scenario);

  Future<void> _loadInitialSnapshot() async {
    try {
      final snapshot = await _load();
      if (!mounted) return;
      setState(() {
        _snapshot ??= snapshot;
        _loadError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _loadError = '$error');
    }
  }

  void _startTelemetry() {
    try {
      _subscription = _watch().listen(
        (snapshot) {
          if (!mounted) return;
          setState(() {
            _snapshot = snapshot;
            _streamError = null;
            _loadError = null;
          });
        },
        onError: (Object error, StackTrace stackTrace) {
          if (!mounted) return;
          setState(() => _streamError = '$error');
        },
      );
    } catch (error) {
      _streamError = '$error';
    }
  }

  Future<void> _selectScenario(String scenario) async {
    if (_pendingScenario != null) return;
    setState(() {
      _pendingScenario = scenario;
      _actionError = null;
    });

    try {
      final snapshot = await _trigger(scenario);
      if (!mounted) return;
      setState(() {
        _snapshot = snapshot;
        _actionError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _actionError = '$error');
    } finally {
      if (mounted) setState(() => _pendingScenario = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;
    final error = _actionError ?? _streamError ?? _loadError;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const CustomPaint(painter: _DashboardBackdrop()),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final horizontalPadding = constraints.maxWidth < 600
                    ? 16.0
                    : 32.0;
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    24,
                    horizontalPadding,
                    40,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1400),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _DashboardHeader(
                            isLive: snapshot != null && _streamError == null,
                            updatedAt: snapshot?.updatedAt,
                          ),
                          const SizedBox(height: 28),
                          if (error != null) ...[
                            _ErrorBanner(message: error),
                            const SizedBox(height: 18),
                          ],
                          if (snapshot == null)
                            const _LoadingPanel()
                          else ...[
                            _KpiSection(state: snapshot.gridState),
                            const SizedBox(height: 14),
                            _LivePowerBalance(nodes: snapshot.nodes),
                            const SizedBox(height: 26),
                            _ScenarioPanel(
                              activeScenario: snapshot.gridState.scenarioName,
                              pendingScenario: _pendingScenario,
                              onSelect: _selectScenario,
                            ),
                            const SizedBox(height: 28),
                            _SectionHeading(
                              title: 'Micro-grid nodes',
                              subtitle:
                                  '${snapshot.nodes.length} assets connected to the live twin',
                              trailing: const _LiveTag(
                                label: 'LIVE TELEMETRY',
                              ),
                            ),
                            const SizedBox(height: 14),
                            _NodeGrid(nodes: snapshot.nodes),
                            const SizedBox(height: 28),
                            _TradeLedger(trades: snapshot.recentTrades),
                          ],
                          const SizedBox(height: 22),
                          const _Footer(),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardBackdrop extends CustomPainter {
  const _DashboardBackdrop();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(bounds, Paint()..color = const Color(0xFF07111E));

    void drawGlow(Offset center, double radius, Color color) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.12),
          color.withValues(alpha: 0.045),
          color.withValues(alpha: 0),
        ],
        stops: const [0, 0.48, 1],
      ).createShader(rect);
      canvas.drawCircle(center, radius, Paint()..shader = shader);
    }

    drawGlow(
      Offset(size.width * 0.12, size.height * 0.08),
      size.shortestSide * 0.9,
      const Color(0xFF18C99A),
    );
    drawGlow(
      Offset(size.width * 0.92, size.height * 0.43),
      size.shortestSide * 0.82,
      const Color(0xFF25B8D2),
    );

    const spacing = 40.0;
    for (var x = 0.0, index = 0; x <= size.width; x += spacing, index++) {
      final major = index % 4 == 0;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        Paint()
          ..color = Colors.white.withValues(alpha: major ? 0.035 : 0.018)
          ..strokeWidth = 1,
      );
    }
    for (var y = 0.0, index = 0; y <= size.height; y += spacing, index++) {
      final major = index % 4 == 0;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        Paint()
          ..color = Colors.white.withValues(alpha: major ? 0.035 : 0.018)
          ..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashboardBackdrop oldDelegate) => false;
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.isLive, this.updatedAt});

  final bool isLive;
  final DateTime? updatedAt;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final status = _LiveTag(
      label: isLive ? 'SYSTEM LIVE' : 'CONNECTING',
      color: isLive ? _accent : const Color(0xFFFFC56E),
      icon: isLive ? Icons.circle : Icons.sync,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: _accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _accent.withValues(alpha: 0.3)),
          ),
          child: const Icon(Icons.bolt_rounded, color: _accent, size: 27),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GRIDPULSE  /  VIRTUAL POWER PLANT',
                style: TextStyle(
                  color: _accent,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.7,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Control Room',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width < 400 ? 23 : 29,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
              if (width >= 540) ...[
                const SizedBox(height: 5),
                const Text(
                  'Community micro-grid digital twin',
                  style: TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: status,
        ),
      ],
    );
  }
}

class _KpiSection extends StatelessWidget {
  const _KpiSection({required this.state});

  final GridState state;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1000
            ? 4
            : constraints.maxWidth >= 350
            ? 2
            : 1;
        final gap = 12.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        final stability = _stabilityFor(state.gridFrequencyHz);
        final cards = [
          _KpiCard(
            label: 'GRID FREQUENCY',
            value: state.gridFrequencyHz.toStringAsFixed(2),
            unit: 'Hz',
            icon: Icons.graphic_eq_rounded,
            accent: const Color(0xFF6FA8FF),
          ),
          _KpiCard(
            label: 'CO₂ AVOIDED',
            value: state.totalCo2SavedKg.toStringAsFixed(1),
            unit: 'kg',
            icon: Icons.eco_outlined,
            accent: _accent,
          ),
          _KpiCard(
            label: 'DYNAMIC TARIFF',
            value: state.currentTariff.toStringAsFixed(2),
            unit: '₹ / kWh',
            icon: Icons.currency_rupee_rounded,
            accent: const Color(0xFFFFC56E),
          ),
          _KpiCard(
            label: 'GRID STABILITY',
            value: '50',
            unit: 'Hz target',
            icon: stability.icon,
            accent: stability.color,
            trailing: stability,
          ),
        ];

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final card in cards) SizedBox(width: width, child: card),
          ],
        );
      },
    );
  }
}

class _LivePowerBalance extends StatelessWidget {
  const _LivePowerBalance({required this.nodes});

  final List<GridNode> nodes;

  @override
  Widget build(BuildContext context) {
    final solarGeneration = nodes.fold<double>(
      0,
      (total, node) => total + node.currentGenerationKw,
    );
    final gridLoad = nodes.fold<double>(
      0,
      (total, node) => total + node.currentLoadKw,
    );
    final averageBatteryReserve = nodes.isEmpty
        ? 0.0
        : nodes.fold<double>(0, (total, node) => total + node.batteryPercent) /
              nodes.length;
    final reserveProgress = averageBatteryReserve.clamp(0, 100) / 100;

    return _Panel(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.bolt_rounded, color: _accent, size: 17),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Live Power Balance',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _LiveTag(label: 'PORTFOLIO'),
            ],
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 620) {
                return Column(
                  children: [
                    _BalanceMetric(
                      label: 'Total Solar Generation',
                      value: solarGeneration,
                      unit: 'kW',
                      accent: _accent,
                      compact: true,
                    ),
                    const SizedBox(height: 14),
                    _BalanceMetric(
                      label: 'Total Grid Load',
                      value: gridLoad,
                      unit: 'kW',
                      accent: const Color(0xFFFFB36B),
                      compact: true,
                    ),
                    const SizedBox(height: 14),
                    _BalanceMetric(
                      label: 'Average Battery Reserve',
                      value: averageBatteryReserve,
                      unit: '%',
                      accent: const Color(0xFF70C7FF),
                      compact: true,
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(
                    child: _BalanceMetric(
                      label: 'Total Solar Generation',
                      value: solarGeneration,
                      unit: 'kW',
                      accent: _accent,
                    ),
                  ),
                  Container(width: 1, height: 42, color: _panelBorder),
                  Expanded(
                    child: _BalanceMetric(
                      label: 'Total Grid Load',
                      value: gridLoad,
                      unit: 'kW',
                      accent: const Color(0xFFFFB36B),
                    ),
                  ),
                  Container(width: 1, height: 42, color: _panelBorder),
                  Expanded(
                    child: _BalanceMetric(
                      label: 'Average Battery Reserve',
                      value: averageBatteryReserve,
                      unit: '%',
                      accent: const Color(0xFF70C7FF),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'BATTERY RESERVE',
                  style: TextStyle(
                    color: _muted,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
              Text(
                '${averageBatteryReserve.toStringAsFixed(1)}%',
                style: const TextStyle(
                  color: Color(0xFF70C7FF),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: reserveProgress,
              minHeight: 6,
              backgroundColor: const Color(0xFF263448),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF70C7FF)),
            ),
          ),
        ],
      ),
    );
  }
}

class _BalanceMetric extends StatelessWidget {
  const _BalanceMetric({
    required this.label,
    required this.value,
    required this.unit,
    required this.accent,
    this.compact = false,
  });

  final String label;
  final double value;
  final String unit;
  final Color accent;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final labelWidget = Text(
      label,
      style: const TextStyle(
        color: _muted,
        fontSize: 10,
        fontWeight: FontWeight.w600,
      ),
    );
    final valueWidget = Text(
      '${value.toStringAsFixed(1)}${unit == '%' ? '%' : ' $unit'}',
      style: TextStyle(
        color: accent,
        fontSize: 19,
        fontWeight: FontWeight.w700,
        height: 1.1,
      ),
    );

    if (compact) {
      return Row(
        children: [
          Expanded(child: labelWidget),
          const SizedBox(width: 12),
          valueWidget,
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          labelWidget,
          const SizedBox(height: 7),
          valueWidget,
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.accent,
    this.trailing,
  });

  final String label;
  final String value;
  final String unit;
  final IconData icon;
  final Color accent;
  final _Stability? trailing;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: accent),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
              if (trailing != null) _StabilityBadge(stability: trailing!),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 6,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: accent,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              Text(
                unit,
                style: const TextStyle(color: _muted, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScenarioPanel extends StatelessWidget {
  const _ScenarioPanel({
    required this.activeScenario,
    required this.pendingScenario,
    required this.onSelect,
  });

  final String activeScenario;
  final String? pendingScenario;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeading(
            title: 'Interactive Grid Sandbox',
            subtitle: 'Inject a grid condition and watch the twin respond',
            trailing: _SandboxTag(),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 1000
                  ? 4
                  : constraints.maxWidth >= 540
                  ? 2
                  : 1;
              const gap = 10.0;
              final width =
                  (constraints.maxWidth - gap * (columns - 1)) / columns;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final scenario in _scenarios)
                    SizedBox(
                      width: width,
                      child: _ScenarioButton(
                        scenario: scenario,
                        isActive: scenario == activeScenario,
                        isLoading: scenario == pendingScenario,
                        isDisabled: pendingScenario != null,
                        onTap: () => onSelect(scenario),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ScenarioButton extends StatelessWidget {
  const _ScenarioButton({
    required this.scenario,
    required this.isActive,
    required this.isLoading,
    required this.isDisabled,
    required this.onTap,
  });

  final String scenario;
  final bool isActive;
  final bool isLoading;
  final bool isDisabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? _accent : const Color(0xFF8293A9);
    return Material(
      color: isActive
          ? _accent.withValues(alpha: 0.1)
          : const Color(0xFF0C1725),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: isDisabled ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive ? _accent.withValues(alpha: 0.65) : _panelBorder,
            ),
          ),
          child: Row(
            children: [
              if (isLoading)
                SizedBox(
                  width: 17,
                  height: 17,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: color,
                  ),
                )
              else
                Icon(
                  isActive ? Icons.radio_button_checked : Icons.bolt_rounded,
                  size: 18,
                  color: color,
                ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  scenario,
                  style: TextStyle(
                    color: isActive ? Colors.white : const Color(0xFFD4DCE6),
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    height: 1.25,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NodeGrid extends StatelessWidget {
  const _NodeGrid({required this.nodes});

  final List<GridNode> nodes;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1050
            ? 3
            : constraints.maxWidth >= 620
            ? 2
            : 1;
        const gap = 12.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final node in nodes)
              SizedBox(
                width: width,
                child: _NodeCard(node: node),
              ),
          ],
        );
      },
    );
  }
}

class _NodeCard extends StatelessWidget {
  const _NodeCard({required this.node});

  final GridNode node;

  @override
  Widget build(BuildContext context) {
    final icon = _nodeIcon(node.nodeType);
    final iconColor = _nodeColor(node.nodeType);
    final battery = node.batteryPercent.clamp(0, 100).toDouble();

    return _Panel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      node.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _formatNodeType(node.nodeType),
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 10,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz, color: _muted, size: 20),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _PowerValue(
                  label: 'GENERATING',
                  value: node.currentGenerationKw,
                  color: _accent,
                  icon: Icons.south_west_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _PowerValue(
                  label: 'LOAD',
                  value: node.currentLoadKw,
                  color: const Color(0xFFFFB36B),
                  icon: Icons.north_east_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.battery_charging_full_rounded,
                color: _muted,
                size: 15,
              ),
              const SizedBox(width: 6),
              const Text(
                'BATTERY',
                style: TextStyle(
                  color: _muted,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
              const Spacer(),
              Text(
                '${battery.toStringAsFixed(0)}%',
                style: const TextStyle(
                  color: Color(0xFFDCE5EF),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: battery / 100,
              minHeight: 6,
              backgroundColor: const Color(0xFF263448),
              valueColor: AlwaysStoppedAnimation(
                battery < 25 ? const Color(0xFFFF7777) : iconColor,
              ),
            ),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              const Icon(
                Icons.stars_rounded,
                color: Color(0xFFFFC56E),
                size: 15,
              ),
              const SizedBox(width: 6),
              const Text(
                'GREEN CREDITS',
                style: TextStyle(
                  color: _muted,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
              const Spacer(),
              Text(
                node.greenCredits.toStringAsFixed(2),
                style: const TextStyle(
                  color: Color(0xFFFFD68F),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PowerValue extends StatelessWidget {
  const _PowerValue({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final double value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1623),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.55,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${value.toStringAsFixed(1)} kW',
                  maxLines: 1,
                  style: TextStyle(
                    color: color,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TradeLedger extends StatelessWidget {
  const _TradeLedger({required this.trades});

  final List<EnergyTrade> trades;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
            child: _SectionHeading(
              title: 'Peer-to-peer energy ledger',
              subtitle: 'Recent community trades and carbon impact',
              trailing: _LiveTag(label: '${trades.length} RECORDS'),
            ),
          ),
          const Divider(height: 1, color: _panelBorder),
          if (trades.isEmpty)
            const Padding(
              padding: EdgeInsets.all(28),
              child: Center(
                child: Text(
                  'No energy trades recorded yet.',
                  style: TextStyle(color: _muted, fontSize: 12),
                ),
              ),
            )
          else
            SizedBox(
              height: math.min(360, trades.length * 76).toDouble(),
              child: ListView.separated(
                itemCount: trades.length,
                padding: const EdgeInsets.symmetric(vertical: 4),
                separatorBuilder: (context, index) =>
                    const Divider(height: 1, color: _panelBorder),
                itemBuilder: (context, index) =>
                    _TradeRow(trade: trades[index]),
              ),
            ),
        ],
      ),
    );
  }
}

class _TradeRow extends StatelessWidget {
  const _TradeRow({required this.trade});

  final EnergyTrade trade;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.solar_power_rounded, color: _accent, size: 17),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  '${trade.sellerName}  →  ${trade.buyerName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFE2E9F1),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${trade.kwhTransferred.toStringAsFixed(2)} kWh',
                style: const TextStyle(
                  color: _accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Padding(
            padding: const EdgeInsets.only(left: 26),
            child: Wrap(
              spacing: 14,
              runSpacing: 4,
              children: [
                _LedgerMetric(
                  icon: Icons.currency_rupee_rounded,
                  label: '${trade.pricePerKwh.toStringAsFixed(2)} / kWh',
                ),
                _LedgerMetric(
                  icon: Icons.eco_outlined,
                  label: '${trade.co2SavedKg.toStringAsFixed(2)} kg CO₂ saved',
                  color: _accent,
                ),
                _LedgerMetric(
                  icon: Icons.schedule_rounded,
                  label: _formatTime(trade.timestamp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LedgerMetric extends StatelessWidget {
  const _LedgerMetric({
    required this.icon,
    required this.label,
    this.color = _muted,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: color, fontSize: 10)),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: _muted, fontSize: 11),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          trailing!,
        ],
      ],
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: _panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _panelBorder),
      ),
      child: child,
    );
  }
}

class _Stability {
  const _Stability(this.label, this.color, this.icon);

  final String label;
  final Color color;
  final IconData icon;
}

_Stability _stabilityFor(double frequency) {
  if (frequency >= 49.95 && frequency <= 50.05) {
    return const _Stability('STABLE', _accent, Icons.check_circle_outline);
  }
  if (frequency >= 49.8 && frequency <= 50.2) {
    return const _Stability(
      'WATCH',
      Color(0xFFFFC56E),
      Icons.warning_amber_rounded,
    );
  }
  return const _Stability(
    'STRESSED',
    Color(0xFFFF7777),
    Icons.error_outline_rounded,
  );
}

class _StabilityBadge extends StatelessWidget {
  const _StabilityBadge({required this.stability});

  final _Stability stability;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: stability.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: stability.color.withValues(alpha: 0.28)),
      ),
      child: Text(
        stability.label,
        maxLines: 1,
        style: TextStyle(
          color: stability.color,
          fontSize: 8,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _LiveTag extends StatelessWidget {
  const _LiveTag({
    required this.label,
    this.color = _accent,
    this.icon = Icons.circle,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.26)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: icon == Icons.circle ? 6 : 12, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            maxLines: 1,
            style: TextStyle(
              color: color,
              fontSize: 8,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}

class _SandboxTag extends StatelessWidget {
  const _SandboxTag();

  @override
  Widget build(BuildContext context) {
    return const _LiveTag(
      label: 'TEST MODE',
      color: Color(0xFF87AFFF),
      icon: Icons.science_outlined,
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFF3A1D26),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF8F3948)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF8B98)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Color(0xFFFFCCD1), fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingPanel extends StatelessWidget {
  const _LoadingPanel();

  @override
  Widget build(BuildContext context) {
    return const _Panel(
      padding: EdgeInsets.symmetric(vertical: 58, horizontal: 20),
      child: Column(
        children: [
          SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: _accent,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Connecting to the live grid twin…',
            style: TextStyle(color: _muted, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.bolt_rounded, color: _accent, size: 14),
        SizedBox(width: 5),
        Text(
          'GRIDPULSE VPP  •  SDG 7 + SDG 13',
          style: TextStyle(
            color: _muted,
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

IconData _nodeIcon(String type) {
  switch (type) {
    case 'solar_prosumer':
      return Icons.solar_power_rounded;
    case 'battery_hub':
      return Icons.battery_charging_full_rounded;
    case 'clinic_critical':
      return Icons.local_hospital_rounded;
    default:
      return Icons.factory_rounded;
  }
}

Color _nodeColor(String type) {
  switch (type) {
    case 'solar_prosumer':
      return _accent;
    case 'battery_hub':
      return const Color(0xFF87AFFF);
    case 'clinic_critical':
      return const Color(0xFFFF8B98);
    default:
      return const Color(0xFFFFB36B);
  }
}

String _formatNodeType(String type) {
  switch (type) {
    case 'solar_prosumer':
      return 'SOLAR PROSUMER';
    case 'battery_hub':
      return 'BATTERY STORAGE';
    case 'clinic_critical':
      return 'CRITICAL CLINIC';
    default:
      return 'INDUSTRIAL CONSUMER';
  }
}

String _formatTime(DateTime time) {
  final local = time.toLocal();
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  final second = local.second.toString().padLeft(2, '0');
  return '$hour:$minute:$second';
}
