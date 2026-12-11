import 'package:json_annotation/json_annotation.dart';
part 'place_order_response_model.g.dart';
@JsonSerializable()
class PlaceOrderResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  PlaceOrderResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory PlaceOrderResponseModel.fromJson(Map<String, dynamic> json) => _$PlaceOrderResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceOrderResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "order_id")
  int? orderId;

  Data({
    this.orderId,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
