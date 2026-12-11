// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_profile_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ViewProfileResponseModel _$ViewProfileResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    ViewProfileResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?
      ..qr_code = json['_qr_code'] as String?
      ..data =
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>)
      ..weight_image = (json['weight_image'] as num?)?.toInt();

Map<String, dynamic> _$ViewProfileResponseModelToJson(
  ViewProfileResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_qr_code': instance.qr_code,
  '_data': instance.data,
  'weight_image': instance.weight_image,
};

Data _$DataFromJson(Map<String, dynamic> json) =>
    Data()
      ..id = (json['id'] as num?)?.toInt()
      ..userType = json['user_type'] as String?
      ..name = json['name'] as String?
      ..email = json['email'] as String?
      ..mobileNumber = json['mobile_number'] as String?
      ..profileImage = json['profile_image'] as String?
      ..coachName = json['coach_name'] as String?
      ..days = (json['days'] as num?)?.toInt()
      ..currentWeight = json['current_weight'] as String?
      ..weightGoal = json['weight_goal'] as String?
      ..dueAmount = (json['due_amount'] as num?)?.toDouble()
      ..createdAt = json['created_at'] as String?;

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'user_type': instance.userType,
  'name': instance.name,
  'email': instance.email,
  'mobile_number': instance.mobileNumber,
  'profile_image': instance.profileImage,
  'coach_name': instance.coachName,
  'days': instance.days,
  'current_weight': instance.currentWeight,
  'weight_goal': instance.weightGoal,
  'due_amount': instance.dueAmount,
  'created_at': instance.createdAt,
};
