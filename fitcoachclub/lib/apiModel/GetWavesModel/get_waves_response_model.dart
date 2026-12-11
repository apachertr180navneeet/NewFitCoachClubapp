import 'package:json_annotation/json_annotation.dart';
part 'get_waves_response_model.g.dart';

@JsonSerializable()
class GetWavesResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  List<Datum>? data;
  @JsonKey(name: "total")
  int? total;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "last_page")
  int? lastPage;

  GetWavesResponseModel();

  factory GetWavesResponseModel.fromJson(Map<String, dynamic> json) => _$GetWavesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetWavesResponseModelToJson(this);
}

@JsonSerializable()
class Datum {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "squad_id")
  dynamic squadId;
  @JsonKey(name: "type")
  Type? type;
  @JsonKey(name: "content")
  String? content;
  @JsonKey(name: "vibes")
  List<String>? vibes;
  @JsonKey(name: "share_type")
  ShareType? shareType;
  @JsonKey(name: "like_count")
  int? likeCount;
  @JsonKey(name: "comment_count")
  int? commentCount;
  @JsonKey(name: "share_count")
  int? shareCount;
  @JsonKey(name: "save_count")
  int? saveCount;
  @JsonKey(name: "image")
  List<String>? image;
  @JsonKey(name: "audio")
  String? audio;
  @JsonKey(name: "audio_name")
  String? audioName;
  @JsonKey(name: "time")
  String? time;
  @JsonKey(name: "is_liked")
  bool? isLiked;
  @JsonKey(name: "is_saved")
  bool? isSaved;
  @JsonKey(name: "user")
  User? user;
  @JsonKey(name: "going")
  int? going;
  @JsonKey(name: "event")
  Event? event;

  Datum();

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}

@JsonSerializable()
class Event {
  @JsonKey(name: "event_title")
  String? eventTitle;
  @JsonKey(name: "host_name")
  String? hostName;
  @JsonKey(name: "tagline")
  String? tagline;
  @JsonKey(name: "event_date")
  String? eventDate;
  @JsonKey(name: "event_start_time")
  String? eventStartTime;
  @JsonKey(name: "event_end_time")
  String? eventEndTime;
  @JsonKey(name: "location")
  String? location;
  @JsonKey(name: "latitude")
  String? latitude;
  @JsonKey(name: "longitude")
  String? longitude;
  @JsonKey(name: "short_description")
  String? shortDescription;
  @JsonKey(name: "additional_points")
  String? additionalPoints;

  Event();

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  Map<String, dynamic> toJson() => _$EventToJson(this);
}

enum ShareType {
  @JsonValue("city")
  CITY,
  @JsonValue("global")
  GLOBAL
}

enum Type {
  @JsonValue("drop")
  DROP,
  @JsonValue("event")
  EVENT
}

@JsonSerializable()
class User {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "username")
  String? username;
  @JsonKey(name: "image")
  String? image;

  User();

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
