import 'package:json_annotation/json_annotation.dart';
part 'notificaitons_response_model.g.dart';

@JsonSerializable()
class NotificaitonsResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "unread_notification")
  int? unreadNotification;
  @JsonKey(name: "_data")
  Data? data;

  NotificaitonsResponseModel({
    this.status,
    this.message,
    this.unreadNotification,
    this.data,
  });

  factory NotificaitonsResponseModel.fromJson(Map<String, dynamic> json) => _$NotificaitonsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificaitonsResponseModelToJson(this);
}

@JsonSerializable()
class Data {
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
  String? nextPageUrl;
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

  Data({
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

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Datum {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "sender_id")
  int? senderId;
  @JsonKey(name: "data_id")
  dynamic dataId;
  @JsonKey(name: "notification_type")
  int? notificationType;
  @JsonKey(name: "notification_title")
  String? notificationTitle;
  @JsonKey(name: "notification_text")
  String? notificationText;
  @JsonKey(name: "sender_name")
  String? senderName;
  @JsonKey(name: "receiver_name")
  String? receiverName;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;

  Datum({
    this.id,
    this.userId,
    this.senderId,
    this.dataId,
    this.notificationType,
    this.notificationTitle,
    this.notificationText,
    this.senderName,
    this.receiverName,
    this.status,
    this.createdAt,
    this.updatedAt,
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
