// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gridpulse_vpp_client/gridpulse_vpp_client.dart';
import 'package:gridpulse_vpp/screens/control_room_dashboard.dart';

void main() {
  testWidgets('dashboard lays out on mobile and desktop without overflow', (
    tester,
  ) async {
    for (final size in [const Size(390, 844), const Size(1440, 1000)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(_dashboard());
      await tester.pumpAndSettle();

      expect(find.text('Control Room'), findsOneWidget);
      expect(find.text('Micro-grid nodes'), findsOneWidget);
      expect(find.text('Interactive Grid Sandbox'), findsOneWidget);
      expect(find.text('Live Power Balance'), findsOneWidget);
      expect(find.text('Total Solar Generation'), findsOneWidget);
      expect(find.text('Total Grid Load'), findsOneWidget);
      expect(find.text('Average Battery Reserve'), findsOneWidget);
      expect(find.text('22.0 kW'), findsNWidgets(3));
      expect(find.text('69.0%'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    }

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });

  testWidgets('scenario selection calls the endpoint and updates active mode', (
    tester,
  ) async {
    String? selectedScenario;

    await tester.pumpWidget(
      _dashboard(
        triggerScenario: (scenario) async {
          selectedScenario = scenario;
          return _snapshot(scenario: scenario);
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Monsoon Cloud Cover'));
    await tester.tap(find.text('Monsoon Cloud Cover'));
    await tester.pumpAndSettle();

    expect(selectedScenario, 'Monsoon Cloud Cover');
    expect(find.text('12.50'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Widget _dashboard({ScenarioTrigger? triggerScenario}) {
  return MaterialApp(
    theme: ThemeData.dark(),
    home: ControlRoomDashboard(
      loadSnapshot: () async => _snapshot(),
      watchTelemetry: () => Stream<VppSnapshot>.value(_snapshot()),
      triggerScenario:
          triggerScenario ?? (scenario) async => _snapshot(scenario: scenario),
    ),
  );
}

VppSnapshot _snapshot({String scenario = 'Normal Sunny Day'}) {
  return VppSnapshot(
    gridState: GridState(
      scenarioName: scenario,
      currentTariff: scenario == 'Monsoon Cloud Cover' ? 12.5 : 8.5,
      gridFrequencyHz: 50,
      totalCo2SavedKg: 12.4,
    ),
    nodes: [
      GridNode(
        name: 'Sunrise Homes',
        nodeType: 'solar_prosumer',
        currentGenerationKw: 22,
        currentLoadKw: 5,
        batteryPercent: 73,
        greenCredits: 1.25,
      ),
      GridNode(
        name: 'Central Clinic',
        nodeType: 'clinic_critical',
        currentGenerationKw: 0,
        currentLoadKw: 17,
        batteryPercent: 65,
        greenCredits: 0,
      ),
    ],
    recentTrades: [
      EnergyTrade(
        sellerName: 'Sunrise Homes',
        buyerName: 'Central Clinic',
        kwhTransferred: 3.2,
        pricePerKwh: 8.5,
        co2SavedKg: 2.3,
        timestamp: DateTime.utc(2026, 12, 23, 10),
      ),
    ],
    updatedAt: DateTime.utc(2026, 12, 23, 10),
  );
}
