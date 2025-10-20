import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'medicine_data.g.dart';

@HiveType(typeId: 0)
class MedicineData extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final DateTime expiryDate;

  @HiveField(2)
  final String imagePath;

  @HiveField(3)
  final String? note;

  MedicineData({
    required this.name,
    required this.expiryDate,
    required this.imagePath,
    this.note,
  });

  // Convert from JSON
  factory MedicineData.fromJson(Map<String, dynamic> json) {
    return MedicineData(
      name: json['name'] as String,
      expiryDate: DateTime.parse(json['expiryDate'] as String),
      imagePath: json['imagePath'] as String,
      note: json['note'] as String?,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'expiryDate': expiryDate.toIso8601String(),
      'imagePath': imagePath,
      'note': note,
    };
  }

  // For editing object easily
  MedicineData copyWith({
    String? name,
    DateTime? expiryDate,
    String? imagePath,
    String? note,
  }) {
    return MedicineData(
      name: name ?? this.name,
      expiryDate: expiryDate ?? this.expiryDate,
      imagePath: imagePath ?? this.imagePath,
      note: note ?? this.note,
    );
  }
}
