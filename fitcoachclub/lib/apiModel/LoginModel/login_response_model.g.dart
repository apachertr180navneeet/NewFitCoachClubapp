// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    LoginResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?
      ..data =
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>);

Map<String, dynamic> _$LoginResponseModelToJson(LoginResponseModel instance) =>
    <String, dynamic>{
      '_status': instance.status,
      '_message': instance.message,
      '_data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) =>
    Data()
      ..accessToken = json['access_token'] as String?
      ..userData =
          json['user_data'] == null
              ? null
              : UserData.fromJson(json['user_data'] as Map<String, dynamic>);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'access_token': instance.accessToken,
  'user_data': instance.userData,
};

UserData _$UserDataFromJson(Map<String, dynamic> json) =>
    UserData()
      ..id = (json['id'] as num?)?.toInt()
      ..userType = json['user_type'] as String?
      ..userState = json['user_state'] as String?
      ..name = json['name'] as String?
      ..email = json['email'] as String?
      ..emailVerifiedAt =
          json['email_verified_at'] == null
              ? null
              : DateTime.parse(json['email_verified_at'] as String)
      ..countryCode = json['country_code']
      ..mobileNumber = json['mobile_number'] as String?
      ..mobileNumberVerifiedAt =
          json['mobile_number_verified_at'] == null
              ? null
              : DateTime.parse(json['mobile_number_verified_at'] as String)
      ..profileImage = json['profile_image'] as String?
      ..qrCode = json['qr_code']
      ..coachName = json['coach_name'] as String?
      ..mealTypeId = (json['meal_type_id'] as num?)?.toInt()
      ..days = (json['days'] as num?)?.toInt()
      ..roleId = (json['role_id'] as num?)?.toInt()
      ..roleType = json['role_type'] as String?
      ..dueAmount = (json['due_amount'] as num?)?.toInt()
      ..lastLoginAt =
          json['last_login_at'] == null
              ? null
              : DateTime.parse(json['last_login_at'] as String)
      ..lastLoginIp = json['last_login_ip'] as String?
      ..uuid = json['uuid']
      ..fcmToken = json['fcm_token']
      ..deviceId = json['device_id']
      ..deviceType = json['device_type']
      ..deviceOs = json['device_os']
      ..deviceOsVersion = json['device_os_version']
      ..deviceManufacturer = json['device_manufacturer']
      ..deviceModel = json['device_model']
      ..appVersion = json['app_version']
      ..status = (json['status'] as num?)?.toInt()
      ..createdBy = (json['created_by'] as num?)?.toInt()
      ..deletedAt = json['deleted_at']
      ..createdAt =
          json['created_at'] == null
              ? null
              : DateTime.parse(json['created_at'] as String)
      ..updatedAt =
          json['updated_at'] == null
              ? null
              : DateTime.parse(json['updated_at'] as String);

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
  'id': instance.id,
  'user_type': instance.userType,
  'user_state': instance.userState,
  'name': instance.name,
  'email': instance.email,
  'email_verified_at': instance.emailVerifiedAt?.toIso8601String(),
  'country_code': instance.countryCode,
  'mobile_number': instance.mobileNumber,
  'mobile_number_verified_at':
      instance.mobileNumberVerifiedAt?.toIso8601String(),
  'profile_image': instance.profileImage,
  'qr_code': instance.qrCode,
  'coach_name': instance.coachName,
  'meal_type_id': instance.mealTypeId,
  'days': instance.days,
  'role_id': instance.roleId,
  'role_type': instance.roleType,
  'due_amount': instance.dueAmount,
  'last_login_at': instance.lastLoginAt?.toIso8601String(),
  'last_login_ip': instance.lastLoginIp,
  'uuid': instance.uuid,
  'fcm_token': instance.fcmToken,
  'device_id': instance.deviceId,
  'device_type': instance.deviceType,
  'device_os': instance.deviceOs,
  'device_os_version': instance.deviceOsVersion,
  'device_manufacturer': instance.deviceManufacturer,
  'device_model': instance.deviceModel,
  'app_version': instance.appVersion,
  'status': instance.status,
  'created_by': instance.createdBy,
  'deleted_at': instance.deletedAt,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
