// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_qr_code_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScanQrCodeResponseModel _$ScanQrCodeResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    ScanQrCodeResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?;

Map<String, dynamic> _$ScanQrCodeResponseModelToJson(
  ScanQrCodeResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
};
