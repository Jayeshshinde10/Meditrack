
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:meditrack/datasource/modals/medicine_data.dart';
import 'package:meditrack/widgets/app_bar.dart';

class MedicineDatailsScreen extends StatefulWidget{
  final int id;

  const MedicineDatailsScreen({required this.id});

  @override
  State<MedicineDatailsScreen> createState()=> _MedicineDatailsScreenState();
}

class _MedicineDatailsScreenState extends State<MedicineDatailsScreen>{
late Box<MedicineData> box ;
late final MedicineData data ;

@override
  void initState() {
    box = Hive.box<MedicineData>('Medicines');
    data = box.values.toList()[widget.id];
    super.initState();
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: CustomAppBar(title: data.name,isleading: true,),
      body: Center(child: Text("${data.name!}"),),
    );
  }

}