import 'package:json_annotation/json_annotation.dart';
part 'check_attendance_response_model.g.dart';

@JsonSerializable()
class CheckAttendanceResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_image_path")
  String? imagePath;
  @JsonKey(name: "_data")
  Data? data;

  CheckAttendanceResponseModel();

  factory CheckAttendanceResponseModel.fromJson(Map<String, dynamic> json) => _$CheckAttendanceResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CheckAttendanceResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "franchise_id")
  dynamic franchiseId;
  @JsonKey(name: "user_id")
  int? userId;



  Data();

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
