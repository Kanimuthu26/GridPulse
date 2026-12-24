// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/control_room_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const GridPulseApp());
}

class GridPulseApp extends StatelessWidget {
  const GridPulseApp({super.key});

  static const _accent = Color(0xFF52E0B8);
  static const _background = Color(0xFF07111E);
  static const _surface = Color(0xFF111D2B);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _accent,
      brightness: Brightness.dark,
      surface: _surface,
    );

    return MaterialApp(
      title: 'GridPulse VPP Control Room',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _background,
        appBarTheme: const AppBarTheme(
          backgroundColor: _background,
          foregroundColor: Colors.white,
        ),
      ),
      home: const ControlRoomDashboard(),
    );
  }
}
