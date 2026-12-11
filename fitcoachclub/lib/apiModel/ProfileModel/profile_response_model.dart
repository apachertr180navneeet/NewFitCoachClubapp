import 'package:json_annotation/json_annotation.dart';
part 'profile_response_model.g.dart';

@JsonSerializable()
class ProfileResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  ProfileResponseModel();

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "vibes_id")
  int? vibesId;
  @JsonKey(name: "social_id")
  dynamic socialId;
  @JsonKey(name: "social_image_url")
  dynamic socialImageUrl;
  @JsonKey(name: "social_service")
  dynamic socialService;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "username")
  String? username;
  @JsonKey(name: "date_of_birth")
  DateTime? dateOfBirth;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "bio")
  String? bio;
  @JsonKey(name: "height")
  dynamic height;
  @JsonKey(name: "weight")
  dynamic weight;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "email_verified_at")
  DateTime? emailVerifiedAt;
  @JsonKey(name: "country_code")
  dynamic countryCode;
  @JsonKey(name: "mobile_number")
  dynamic mobileNumber;
  @JsonKey(name: "mobile_number_verified_at")
  dynamic mobileNumberVerifiedAt;
  @JsonKey(name: "profile_image")
  String? profileImage;
  @JsonKey(name: "current_latitude")
  dynamic currentLatitude;
  @JsonKey(name: "current_longitude")
  dynamic currentLongitude;
  @JsonKey(name: "role_id")
  dynamic roleId;
  @JsonKey(name: "role_type")
  String? roleType;
  @JsonKey(name: "last_login_at")
  DateTime? lastLoginAt;
  @JsonKey(name: "last_activity_at")
  dynamic lastActivityAt;
  @JsonKey(name: "last_login_ip")
  String? lastLoginIp;
  @JsonKey(name: "is_profile_completed")
  int? isProfileCompleted;
  @JsonKey(name: "uuid")
  dynamic uuid;
  @JsonKey(name: "platform")
  String? platform;
  @JsonKey(name: "device_id")
  dynamic deviceId;
  @JsonKey(name: "device_type")
  dynamic deviceType;
  @JsonKey(name: "fcm_token")
  dynamic fcmToken;
  @JsonKey(name: "device_os")
  dynamic deviceOs;
  @JsonKey(name: "device_os_version")
  dynamic deviceOsVersion;
  @JsonKey(name: "device_manufacturer")
  dynamic deviceManufacturer;
  @JsonKey(name: "device_model")
  dynamic deviceModel;
  @JsonKey(name: "app_version")
  dynamic appVersion;
  @JsonKey(name: "is_guest")
  int? isGuest;
  @JsonKey(name: "notification_status")
  int? notificationStatus;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "is_subscribe")
  int? isSubscribe;
  @JsonKey(name: "rating")
  int? rating;
  @JsonKey(name: "rating_count")
  int? ratingCount;
  @JsonKey(name: "created_by")
  dynamic createdBy;
  @JsonKey(name: "updated_by")
  dynamic updatedBy;
  @JsonKey(name: "delete_reason")
  dynamic deleteReason;
  @JsonKey(name: "deleted_at")
  dynamic deletedAt;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;
  @JsonKey(name: "tags")
  List<dynamic>? tags;
  @JsonKey(name: "attribute_history")
  List<dynamic>? attributeHistory;
  @JsonKey(name: "followers_count")
  int? followersCount;
  @JsonKey(name: "followings_count")
  int? followingsCount;
  @JsonKey(name: "is_rating")
  int? isRating;
  @JsonKey(name: "drops_count")
  int? dropsCount;
  @JsonKey(name: "event_count")
  int? eventCount;
  @JsonKey(name: "xp")
  int? xp;
  @JsonKey(name: "last_drop")
  dynamic lastDrop;
  @JsonKey(name: "last_event")
  LastEvent? lastEvent;
  @JsonKey(name: "vibe")
  Vibe? vibe;

  Data();

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class LastEvent {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "content")
  dynamic content;
  @JsonKey(name: "vibes")
  List<String>? vibes;
  @JsonKey(name: "share_type")
  String? shareType;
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
  dynamic audio;
  @JsonKey(name: "audio_name")
  dynamic audioName;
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

  LastEvent();

  factory LastEvent.fromJson(Map<String, dynamic> json) => _$LastEventFromJson(json);

  Map<String, dynamic> toJson() => _$LastEventToJson(this);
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

@JsonSerializable()
class Vibe {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;

  Vibe();

  factory Vibe.fromJson(Map<String, dynamic> json) => _$VibeFromJson(json);

  Map<String, dynamic> toJson() => _$VibeToJson(this);
}

