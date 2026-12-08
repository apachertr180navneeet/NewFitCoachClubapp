import 'package:json_annotation/json_annotation.dart';
part 'ScanQrCodeResponseModel.g.dart';

@JsonSerializable()
class ScanQrCodeResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;

  ScanQrCodeResponseModel();

  factory ScanQrCodeResponseModel.fromJson(Map<String, dynamic> json) => _$ScanQrCodeResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScanQrCodeResponseModelToJson(this);
}
