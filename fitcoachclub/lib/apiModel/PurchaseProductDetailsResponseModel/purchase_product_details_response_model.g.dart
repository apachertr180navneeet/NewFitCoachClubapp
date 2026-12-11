// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_product_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseProductDetailsResponseModel
_$PurchaseProductDetailsResponseModelFromJson(Map<String, dynamic> json) =>
    PurchaseProductDetailsResponseModel(
      status: json['_status'] as bool?,
      message: json['_message'] as String?,
      data:
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PurchaseProductDetailsResponseModelToJson(
  PurchaseProductDetailsResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  id: (json['id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  orderNumber: json['order_number'] as String?,
  orderDate:
      json['order_date'] == null
          ? null
          : DateTime.parse(json['order_date'] as String),
  productQuantity: (json['product_quantity'] as num?)?.toInt(),
  netAmount: json['net_amount'] as String?,
  orderDetails:
      (json['order_details'] as List<dynamic>?)
          ?.map((e) => OrderDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'order_number': instance.orderNumber,
  'order_date': instance.orderDate?.toIso8601String(),
  'product_quantity': instance.productQuantity,
  'net_amount': instance.netAmount,
  'order_details': instance.orderDetails,
};

OrderDetail _$OrderDetailFromJson(Map<String, dynamic> json) => OrderDetail(
  id: (json['id'] as num?)?.toInt(),
  orderId: (json['order_id'] as num?)?.toInt(),
  productId: (json['product_id'] as num?)?.toInt(),
  name: json['name'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
  image: json['image'] as String?,
  price: json['price'] as String?,
  netAmount: json['net_amount'] as String?,
);

Map<String, dynamic> _$OrderDetailToJson(OrderDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'product_id': instance.productId,
      'name': instance.name,
      'quantity': instance.quantity,
      'image': instance.image,
      'price': instance.price,
      'net_amount': instance.netAmount,
    };
