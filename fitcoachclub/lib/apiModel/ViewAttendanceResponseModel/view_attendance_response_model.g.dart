// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_attendance_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ViewAttendanceResponseModel _$ViewAttendanceResponseModelFromJson(
  Map<String, dynamic> json,
) => ViewAttendanceResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  data:
      json['_data'] == null
          ? null
          : Data.fromJson(json['_data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ViewAttendanceResponseModelToJson(
  ViewAttendanceResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  year: json['year'] as String?,
  month: json['month'] as String?,
  presentDates:
      (json['present_dates'] as List<dynamic>?)
          ?.map((e) => DateTime.parse(e as String))
          .toList(),
  absentDates:
      (json['absent_dates'] as List<dynamic>?)
          ?.map((e) => DateTime.parse(e as String))
          .toList(),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'year': instance.year,
  'month': instance.month,
  'present_dates':
      instance.presentDates?.map((e) => e.toIso8601String()).toList(),
  'absent_dates':
      instance.absentDates?.map((e) => e.toIso8601String()).toList(),
};
