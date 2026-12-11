import 'package:json_annotation/json_annotation.dart';
part 'purchase_product_details_response_model.g.dart';
@JsonSerializable()
class PurchaseProductDetailsResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  PurchaseProductDetailsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory PurchaseProductDetailsResponseModel.fromJson(Map<String, dynamic> json) => _$PurchaseProductDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseProductDetailsResponseModelToJson(this);
}

@JsonSerializable()
class Data {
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
  @JsonKey(name: "order_details")
  List<OrderDetail>? orderDetails;

  Data({
    this.id,
    this.userId,
    this.orderNumber,
    this.orderDate,
    this.productQuantity,
    this.netAmount,
    this.orderDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class OrderDetail {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "order_id")
  int? orderId;
  @JsonKey(name: "product_id")
  int? productId;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "quantity")
  int? quantity;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "price")
  String? price;
  @JsonKey(name: "net_amount")
  String? netAmount;

  OrderDetail({
    this.id,
    this.orderId,
    this.productId,
    this.name,
    this.quantity,
    this.image,
    this.price,
    this.netAmount,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) => _$OrderDetailFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailToJson(this);
}
