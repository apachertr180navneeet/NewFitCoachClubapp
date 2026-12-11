// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_order_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaceOrderResponseModel _$PlaceOrderResponseModelFromJson(
  Map<String, dynamic> json,
) => PlaceOrderResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  data:
      json['_data'] == null
          ? null
          : Data.fromJson(json['_data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlaceOrderResponseModelToJson(
  PlaceOrderResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) =>
    Data(orderId: (json['order_id'] as num?)?.toInt());

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'order_id': instance.orderId,
};
