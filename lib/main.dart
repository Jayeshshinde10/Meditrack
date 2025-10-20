import 'package:flutter/material.dart';

import 'package:hive_flutter/adapters.dart';
import 'package:meditrack/datasource/modals/medicine_data.dart';
import 'package:meditrack/routes/router.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Hive.initFlutter();
    Hive.registerAdapter(MedicineDataAdapter());
    await Hive.openBox<MedicineData>('Medicines');
    runApp(const MyApp());
  } catch (e) {
    debugPrint('Hive initialization failed: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'MediTrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
      ),
      routerConfig: appRouter,
    );
  }
}
