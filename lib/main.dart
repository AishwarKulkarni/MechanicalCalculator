import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:mechenical_calculator/calculator_screen.dart';
import 'package:mechenical_calculator/theme/calculator_theme.dart';

import 'package:mechenical_calculator/audio_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AudioManager().init();
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MechanicalCalculatorApp(),
    ),
  );
}

class MechanicalCalculatorApp extends StatelessWidget {
  const MechanicalCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Mechanical Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFEBE5D9)),
        useMaterial3: true,
        extensions: const [CalculatorTheme.light],
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEBE5D9),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        extensions: const [CalculatorTheme.dark],
      ),
      themeMode: ThemeMode.system,
      home: const CalculatorScreen(),
    );
  }
}
