import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given VPP endpoint', (sessionBuilder, endpoints) {
    test('seeds neighborhood nodes and records peer energy trades', () async {
      final snapshot = await endpoints.vpp.getSnapshot(sessionBuilder);

      expect(snapshot.nodes, hasLength(8));
      expect(snapshot.recentTrades, isNotEmpty);
      expect(snapshot.gridState.totalCo2SavedKg, greaterThan(0));
    });

    test('triggerScenario applies each supported scenario', () async {
      const expectedTariffs = {
        'Normal Sunny Day': 8.5,
        'Afternoon Solar Surge': 6.2,
        'Monsoon Cloud Cover': 12.5,
        '7 PM Peak Grid Stress': 18.0,
      };

      for (final entry in expectedTariffs.entries) {
        final snapshot = await endpoints.vpp.triggerScenario(
          sessionBuilder,
          entry.key,
        );

        expect(snapshot.gridState.scenarioName, entry.key);
        expect(snapshot.gridState.currentTariff, entry.value);
      }
    });

    test('watchGrid immediately streams the current snapshot', () async {
      final snapshot = await endpoints.vpp.watchGrid(sessionBuilder).first;

      expect(snapshot.nodes, hasLength(8));
      expect(snapshot.updatedAt.isUtc, isTrue);
    });

    test('rejects unsupported scenarios', () async {
      await expectLater(
        endpoints.vpp.triggerScenario(sessionBuilder, 'Unexpected Scenario'),
        throwsArgumentError,
      );
    });
  });
}
