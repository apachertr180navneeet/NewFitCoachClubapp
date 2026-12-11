
import 'package:json_annotation/json_annotation.dart';
part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  LoginResponseModel();

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => _$LoginResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "access_token")
  String? accessToken;
  @JsonKey(name: "user_data")
  UserData? userData;

  Data();

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class UserData {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_type")
  String? userType;
  @JsonKey(name: "user_state")
  String? userState;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "email_verified_at")
  DateTime? emailVerifiedAt;
  @JsonKey(name: "country_code")
  dynamic countryCode;
  @JsonKey(name: "mobile_number")
  String? mobileNumber;
  @JsonKey(name: "mobile_number_verified_at")
  DateTime? mobileNumberVerifiedAt;
  @JsonKey(name: "profile_image")
  String? profileImage;
  @JsonKey(name: "qr_code")
  dynamic qrCode;
  @JsonKey(name: "coach_name")
  String? coachName;
  @JsonKey(name: "meal_type_id")
  int? mealTypeId;
  @JsonKey(name: "days")
  int? days;
  @JsonKey(name: "role_id")
  int? roleId;
  @JsonKey(name: "role_type")
  String? roleType;
  @JsonKey(name: "due_amount")
  int? dueAmount;
  @JsonKey(name: "last_login_at")
  DateTime? lastLoginAt;
  @JsonKey(name: "last_login_ip")
  String? lastLoginIp;
  @JsonKey(name: "uuid")
  dynamic uuid;
  @JsonKey(name: "fcm_token")
  dynamic fcmToken;
  @JsonKey(name: "device_id")
  dynamic deviceId;
  @JsonKey(name: "device_type")
  dynamic deviceType;
  @JsonKey(name: "device_os")
  dynamic deviceOs;
  @JsonKey(name: "device_os_version")
  dynamic deviceOsVersion;
  @JsonKey(name: "device_manufacturer")
  dynamic deviceManufacturer;
  @JsonKey(name: "device_model")
  dynamic deviceModel;
  @JsonKey(name: "app_version")
  dynamic appVersion;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "created_by")
  int? createdBy;
  @JsonKey(name: "deleted_at")
  dynamic deletedAt;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;

  UserData();

  factory UserData.fromJson(Map<String, dynamic> json) => _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);
}
