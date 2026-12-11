// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_orders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyOrdersResponseModel _$MyOrdersResponseModelFromJson(
  Map<String, dynamic> json,
) => MyOrdersResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  data:
      (json['_data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$MyOrdersResponseModelToJson(
  MyOrdersResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  id: (json['id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  orderNumber: json['order_number'] as String?,
  orderDate:
      json['order_date'] == null
          ? null
          : DateTime.parse(json['order_date'] as String),
  productQuantity: (json['product_quantity'] as num?)?.toInt(),
  netAmount: json['net_amount'] as String?,
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'order_number': instance.orderNumber,
  'order_date': instance.orderDate?.toIso8601String(),
  'product_quantity': instance.productQuantity,
  'net_amount': instance.netAmount,
};
