import 'package:json_annotation/json_annotation.dart';
part 'announcement_response_model.g.dart';

@JsonSerializable()
class AnnouncementResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  AnnouncementResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory AnnouncementResponseModel.fromJson(Map<String, dynamic> json) => _$AnnouncementResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AnnouncementResponseModelToJson(this);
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
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "image")
  String? image;

  Datum({
    this.id,
    this.title,
    this.type,
    this.image,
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
