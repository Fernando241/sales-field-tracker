import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'app/home_page.dart';
import 'shared/database/database_service.dart';

/* import 'shared/database/database_debug_test.dart'; */

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  sqfliteFfiInit();

  databaseFactory = databaseFactoryFfi;

  await DatabaseService.instance.database;

  /* await runDatabaseDebugTest(); */

  runApp(const SalesFieldTrackerApp());
}

class SalesFieldTrackerApp extends StatelessWidget {
  const SalesFieldTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sales Field Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}