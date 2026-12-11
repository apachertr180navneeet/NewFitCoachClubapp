import 'package:json_annotation/json_annotation.dart';
part 'view_attendance_response_model.g.dart';

@JsonSerializable()
class ViewAttendanceResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  ViewAttendanceResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory ViewAttendanceResponseModel.fromJson(Map<String, dynamic> json) => _$ViewAttendanceResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ViewAttendanceResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "year")
  String? year;
  @JsonKey(name: "month")
  String? month;
  @JsonKey(name: "present_dates")
  List<DateTime>? presentDates;
  @JsonKey(name: "absent_dates")
  List<DateTime>? absentDates;

  Data({
    this.year,
    this.month,
    this.presentDates,
    this.absentDates,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
