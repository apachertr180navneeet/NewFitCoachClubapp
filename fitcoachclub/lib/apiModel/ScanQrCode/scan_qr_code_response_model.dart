import 'package:json_annotation/json_annotation.dart';
part 'scan_qr_code_response_model.g.dart';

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
