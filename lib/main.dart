import 'dart:async';
import 'dart:developer' as dev;
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/home_shell.dart';

void main() {
  FlutterError.onError = (details) {
    dev.log('FLUTTER_ERROR: ${details.exceptionAsString()}\n${details.stack}');
  };
  runZonedGuarded(() {
    runApp(const AppAseguramiento());
  }, (error, stack) {
    dev.log('ZONE_ERROR: $error\n$stack');
  });
}

class AppAseguramiento extends StatelessWidget {
  const AppAseguramiento({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APP Aseguramiento en Salud',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const HomeShell(),
    );
  }
}
