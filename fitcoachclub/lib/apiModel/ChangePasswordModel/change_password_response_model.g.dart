// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordResponseModel _$ChangePasswordResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    ChangePasswordResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?
      ..data = json['_data'];

Map<String, dynamic> _$ChangePasswordResponseModelToJson(
  ChangePasswordResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};
