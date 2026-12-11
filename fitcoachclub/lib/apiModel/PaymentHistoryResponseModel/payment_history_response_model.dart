import 'package:json_annotation/json_annotation.dart';
part 'payment_history_response_model.g.dart';

@JsonSerializable()
class PaymentHistoryResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  PaymentHistoryData? data;

  PaymentHistoryResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory PaymentHistoryResponseModel.fromJson(Map<String, dynamic> json) => _$PaymentHistoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentHistoryResponseModelToJson(this);
}

@JsonSerializable()
class PaymentHistoryData {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "data")
  List<Datum>? data;
  @JsonKey(name: "first_page_url")
  String? firstPageUrl;
  @JsonKey(name: "from")
  int? from;
  @JsonKey(name: "last_page")
  int? lastPage;
  @JsonKey(name: "last_page_url")
  String? lastPageUrl;
  @JsonKey(name: "links")
  List<Link>? links;
  @JsonKey(name: "next_page_url")
  dynamic nextPageUrl;
  @JsonKey(name: "path")
  String? path;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "prev_page_url")
  dynamic prevPageUrl;
  @JsonKey(name: "to")
  int? to;
  @JsonKey(name: "total")
  int? total;

  PaymentHistoryData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory PaymentHistoryData.fromJson(Map<String, dynamic> json) => _$PaymentHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentHistoryDataToJson(this);
}

@JsonSerializable()
class Datum {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "order_id")
  int? orderId;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "total_amount")
  String? totalAmount;
  @JsonKey(name: "payment_type")
  String? paymentType;

  Datum({
    this.id,
    this.userId,
    this.orderId,
    this.title,
    this.totalAmount,
    this.paymentType,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}

@JsonSerializable()
class Link {
  @JsonKey(name: "url")
  String? url;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "active")
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => _$LinkFromJson(json);

  Map<String, dynamic> toJson() => _$LinkToJson(this);
}
