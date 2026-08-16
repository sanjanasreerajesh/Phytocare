// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
part of 'stored_plant.dart';

class StoredPlantAdapter extends TypeAdapter<StoredPlant> {
  @override
  final int typeId = 0;

  @override
  StoredPlant read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StoredPlant(
      id: fields[0] as String,
      name: fields[1] as String,
      type: fields[2] as String,
      datePlanted: fields[3] as String,
      healthIndex: fields[4] as int,
      iconCodePoint: fields[5] as int,
      note: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, StoredPlant obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.datePlanted)
      ..writeByte(4)
      ..write(obj.healthIndex)
      ..writeByte(5)
      ..write(obj.iconCodePoint)
      ..writeByte(6)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StoredPlantAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
