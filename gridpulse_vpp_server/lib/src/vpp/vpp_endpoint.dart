import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'vpp_simulator.dart';

class VppEndpoint extends Endpoint {
  Future<VppSnapshot> getSnapshot(Session session) {
    return VppSimulator.advance(session, force: true);
  }

  Stream<VppSnapshot> watchGrid(Session session) async* {
    await VppSimulator.ensureSeeded(session);

    while (true) {
      yield await VppSimulator.advance(session);
      await Future<void>.delayed(const Duration(seconds: 3));
    }
  }

  Future<VppSnapshot> triggerScenario(Session session, String scenario) async {
    await VppSimulator.setScenario(session, scenario);
    return VppSimulator.advance(session, force: true);
  }
}
