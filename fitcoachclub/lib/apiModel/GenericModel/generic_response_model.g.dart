// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenericResponseModel _$GenericResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    GenericResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?;

Map<String, dynamic> _$GenericResponseModelToJson(
  GenericResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
};
