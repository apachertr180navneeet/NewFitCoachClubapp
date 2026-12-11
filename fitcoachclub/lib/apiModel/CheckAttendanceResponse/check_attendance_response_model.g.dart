// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_attendance_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckAttendanceResponseModel _$CheckAttendanceResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    CheckAttendanceResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?
      ..imagePath = json['_image_path'] as String?
      ..data =
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>);

Map<String, dynamic> _$CheckAttendanceResponseModelToJson(
  CheckAttendanceResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_image_path': instance.imagePath,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) =>
    Data()
      ..id = (json['id'] as num?)?.toInt()
      ..franchiseId = json['franchise_id']
      ..userId = (json['user_id'] as num?)?.toInt();

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'franchise_id': instance.franchiseId,
  'user_id': instance.userId,
};
