import 'package:json_annotation/json_annotation.dart';

part 'view_profile_response_model.g.dart';

@JsonSerializable()
class ViewProfileResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_qr_code")
  String? qr_code;
  @JsonKey(name: "_data")
  Data? data;
  @JsonKey(name: "weight_image")
  int? weight_image;
  ViewProfileResponseModel();

  factory ViewProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ViewProfileResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ViewProfileResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_type")
  String? userType;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "mobile_number")
  String? mobileNumber;
  @JsonKey(name: "profile_image")
  String? profileImage;
  @JsonKey(name: "coach_name")
  String? coachName;
  @JsonKey(name: "days")
  int? days;
  @JsonKey(name: "current_weight")
  String? currentWeight;
  @JsonKey(name: "weight_goal")
  String? weightGoal;
  @JsonKey(name: "due_amount")
  double? dueAmount;
  @JsonKey(name: "created_at")
  String? createdAt;

  Data();

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
