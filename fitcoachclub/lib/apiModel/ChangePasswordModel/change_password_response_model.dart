import 'package:json_annotation/json_annotation.dart';
part 'change_password_response_model.g.dart';

@JsonSerializable()
class ChangePasswordResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  dynamic data;

  ChangePasswordResponseModel();

  factory ChangePasswordResponseModel.fromJson(Map<String, dynamic> json) => _$ChangePasswordResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordResponseModelToJson(this);
}
