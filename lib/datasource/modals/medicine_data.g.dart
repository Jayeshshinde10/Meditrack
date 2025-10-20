// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medicine_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedicineDataAdapter extends TypeAdapter<MedicineData> {
  @override
  final int typeId = 0;

  @override
  MedicineData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MedicineData(
      name: fields[0] as String,
      expiryDate: fields[1] as DateTime,
      imagePath: fields[2] as String,
      note: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, MedicineData obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.expiryDate)
      ..writeByte(2)
      ..write(obj.imagePath)
      ..writeByte(3)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicineDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
