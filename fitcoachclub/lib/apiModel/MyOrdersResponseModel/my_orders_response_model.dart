import 'package:json_annotation/json_annotation.dart';
part 'my_orders_response_model.g.dart';
@JsonSerializable()
class MyOrdersResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  List<Datum>? data;

  MyOrdersResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory MyOrdersResponseModel.fromJson(Map<String, dynamic> json) => _$MyOrdersResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrdersResponseModelToJson(this);
}

@JsonSerializable()
class Datum {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "order_number")
  String? orderNumber;
  @JsonKey(name: "order_date")
  DateTime? orderDate;
  @JsonKey(name: "product_quantity")
  int? productQuantity;
  @JsonKey(name: "net_amount")
  String? netAmount;

  Datum({
    this.id,
    this.userId,
    this.orderNumber,
    this.orderDate,
    this.productQuantity,
    this.netAmount,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}
