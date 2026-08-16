// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
part of 'stored_scan_record.dart';

class StoredScanRecordAdapter extends TypeAdapter<StoredScanRecord> {
  @override
  final int typeId = 1;

  @override
  StoredScanRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StoredScanRecord(
      id: fields[0] as String,
      plantName: fields[1] as String,
      issueSummary: fields[2] as String,
      dateIso: fields[3] as String,
      statusIndex: fields[4] as int,
      iconCodePoint: fields[5] as int,
      confidence: fields[6] as String,
      diagnosisId: fields[7] as String?,
      imagePath: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, StoredScanRecord obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.plantName)
      ..writeByte(2)
      ..write(obj.issueSummary)
      ..writeByte(3)
      ..write(obj.dateIso)
      ..writeByte(4)
      ..write(obj.statusIndex)
      ..writeByte(5)
      ..write(obj.iconCodePoint)
      ..writeByte(6)
      ..write(obj.confidence)
      ..writeByte(7)
      ..write(obj.diagnosisId)
      ..writeByte(8)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StoredScanRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
