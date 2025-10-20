import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meditrack/datasource/modals/medicine_data.dart';
import 'package:meditrack/routes/routes.dart';
import 'package:meditrack/widgets/app_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late Box<MedicineData> box;
  @override
  void initState() {
    // TODO: implement initState
    box = Hive.box<MedicineData>('Medicines');
    box.add(
      MedicineData(
        name: "${box.values.length}",
        expiryDate: DateTime.now(),
        imagePath: "",
        note: "",
      ),
    );

    Future.delayed(Duration(seconds: 3), () {
      context.go(Routes.home);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Center(child: Text("${identical(context, context)}")),
    );
  }
}
