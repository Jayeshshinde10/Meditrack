import 'package:meditrack/datasource/modals/medicine_data.dart';

class LocalDatasource {
  Future<List<MedicineData>> getMedicineData() async {
    return [];
  }

  Future<MedicineData> getMedicineDetails() async {
    return MedicineData.fromJson({});
  }

  void storeMedicineDatails(Map<String, dynamic> data) {
    return;
  }

  void updateMedicineDatails(MedicineData data, int index) {}

  void deleteMedicineDatails(int index) {}
}
