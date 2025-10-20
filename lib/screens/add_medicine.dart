import 'package:flutter/material.dart';
import 'package:meditrack/widgets/app_bar.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(isSettings: true, onToggle: () {}),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Form(child: Column(children: [Text("Add Medicines")])),
      ),
    );
  }
}
