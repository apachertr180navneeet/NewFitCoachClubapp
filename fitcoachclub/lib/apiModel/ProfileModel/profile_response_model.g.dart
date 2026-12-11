// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileResponseModel _$ProfileResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    ProfileResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?
      ..data =
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>);

Map<String, dynamic> _$ProfileResponseModelToJson(
  ProfileResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) =>
    Data()
      ..id = (json['id'] as num?)?.toInt()
      ..vibesId = (json['vibes_id'] as num?)?.toInt()
      ..socialId = json['social_id']
      ..socialImageUrl = json['social_image_url']
      ..socialService = json['social_service']
      ..name = json['name'] as String?
      ..username = json['username'] as String?
      ..dateOfBirth =
          json['date_of_birth'] == null
              ? null
              : DateTime.parse(json['date_of_birth'] as String)
      ..gender = json['gender'] as String?
      ..bio = json['bio'] as String?
      ..height = json['height']
      ..weight = json['weight']
      ..email = json['email'] as String?
      ..emailVerifiedAt =
          json['email_verified_at'] == null
              ? null
              : DateTime.parse(json['email_verified_at'] as String)
      ..countryCode = json['country_code']
      ..mobileNumber = json['mobile_number']
      ..mobileNumberVerifiedAt = json['mobile_number_verified_at']
      ..profileImage = json['profile_image'] as String?
      ..currentLatitude = json['current_latitude']
      ..currentLongitude = json['current_longitude']
      ..roleId = json['role_id']
      ..roleType = json['role_type'] as String?
      ..lastLoginAt =
          json['last_login_at'] == null
              ? null
              : DateTime.parse(json['last_login_at'] as String)
      ..lastActivityAt = json['last_activity_at']
      ..lastLoginIp = json['last_login_ip'] as String?
      ..isProfileCompleted = (json['is_profile_completed'] as num?)?.toInt()
      ..uuid = json['uuid']
      ..platform = json['platform'] as String?
      ..deviceId = json['device_id']
      ..deviceType = json['device_type']
      ..fcmToken = json['fcm_token']
      ..deviceOs = json['device_os']
      ..deviceOsVersion = json['device_os_version']
      ..deviceManufacturer = json['device_manufacturer']
      ..deviceModel = json['device_model']
      ..appVersion = json['app_version']
      ..isGuest = (json['is_guest'] as num?)?.toInt()
      ..notificationStatus = (json['notification_status'] as num?)?.toInt()
      ..status = (json['status'] as num?)?.toInt()
      ..isSubscribe = (json['is_subscribe'] as num?)?.toInt()
      ..rating = (json['rating'] as num?)?.toInt()
      ..ratingCount = (json['rating_count'] as num?)?.toInt()
      ..createdBy = json['created_by']
      ..updatedBy = json['updated_by']
      ..deleteReason = json['delete_reason']
      ..deletedAt = json['deleted_at']
      ..createdAt =
          json['created_at'] == null
              ? null
              : DateTime.parse(json['created_at'] as String)
      ..updatedAt =
          json['updated_at'] == null
              ? null
              : DateTime.parse(json['updated_at'] as String)
      ..tags = json['tags'] as List<dynamic>?
      ..attributeHistory = json['attribute_history'] as List<dynamic>?
      ..followersCount = (json['followers_count'] as num?)?.toInt()
      ..followingsCount = (json['followings_count'] as num?)?.toInt()
      ..isRating = (json['is_rating'] as num?)?.toInt()
      ..dropsCount = (json['drops_count'] as num?)?.toInt()
      ..eventCount = (json['event_count'] as num?)?.toInt()
      ..xp = (json['xp'] as num?)?.toInt()
      ..lastDrop = json['last_drop']
      ..lastEvent =
          json['last_event'] == null
              ? null
              : LastEvent.fromJson(json['last_event'] as Map<String, dynamic>)
      ..vibe =
          json['vibe'] == null
              ? null
              : Vibe.fromJson(json['vibe'] as Map<String, dynamic>);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'vibes_id': instance.vibesId,
  'social_id': instance.socialId,
  'social_image_url': instance.socialImageUrl,
  'social_service': instance.socialService,
  'name': instance.name,
  'username': instance.username,
  'date_of_birth': instance.dateOfBirth?.toIso8601String(),
  'gender': instance.gender,
  'bio': instance.bio,
  'height': instance.height,
  'weight': instance.weight,
  'email': instance.email,
  'email_verified_at': instance.emailVerifiedAt?.toIso8601String(),
  'country_code': instance.countryCode,
  'mobile_number': instance.mobileNumber,
  'mobile_number_verified_at': instance.mobileNumberVerifiedAt,
  'profile_image': instance.profileImage,
  'current_latitude': instance.currentLatitude,
  'current_longitude': instance.currentLongitude,
  'role_id': instance.roleId,
  'role_type': instance.roleType,
  'last_login_at': instance.lastLoginAt?.toIso8601String(),
  'last_activity_at': instance.lastActivityAt,
  'last_login_ip': instance.lastLoginIp,
  'is_profile_completed': instance.isProfileCompleted,
  'uuid': instance.uuid,
  'platform': instance.platform,
  'device_id': instance.deviceId,
  'device_type': instance.deviceType,
  'fcm_token': instance.fcmToken,
  'device_os': instance.deviceOs,
  'device_os_version': instance.deviceOsVersion,
  'device_manufacturer': instance.deviceManufacturer,
  'device_model': instance.deviceModel,
  'app_version': instance.appVersion,
  'is_guest': instance.isGuest,
  'notification_status': instance.notificationStatus,
  'status': instance.status,
  'is_subscribe': instance.isSubscribe,
  'rating': instance.rating,
  'rating_count': instance.ratingCount,
  'created_by': instance.createdBy,
  'updated_by': instance.updatedBy,
  'delete_reason': instance.deleteReason,
  'deleted_at': instance.deletedAt,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'tags': instance.tags,
  'attribute_history': instance.attributeHistory,
  'followers_count': instance.followersCount,
  'followings_count': instance.followingsCount,
  'is_rating': instance.isRating,
  'drops_count': instance.dropsCount,
  'event_count': instance.eventCount,
  'xp': instance.xp,
  'last_drop': instance.lastDrop,
  'last_event': instance.lastEvent,
  'vibe': instance.vibe,
};

LastEvent _$LastEventFromJson(Map<String, dynamic> json) =>
    LastEvent()
      ..id = (json['id'] as num?)?.toInt()
      ..type = json['type'] as String?
      ..content = json['content']
      ..vibes =
          (json['vibes'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..shareType = json['share_type'] as String?
      ..likeCount = (json['like_count'] as num?)?.toInt()
      ..commentCount = (json['comment_count'] as num?)?.toInt()
      ..shareCount = (json['share_count'] as num?)?.toInt()
      ..saveCount = (json['save_count'] as num?)?.toInt()
      ..image =
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..audio = json['audio']
      ..audioName = json['audio_name']
      ..time = json['time'] as String?
      ..isLiked = json['is_liked'] as bool?
      ..isSaved = json['is_saved'] as bool?
      ..user =
          json['user'] == null
              ? null
              : User.fromJson(json['user'] as Map<String, dynamic>)
      ..going = (json['going'] as num?)?.toInt()
      ..event =
          json['event'] == null
              ? null
              : Event.fromJson(json['event'] as Map<String, dynamic>);

Map<String, dynamic> _$LastEventToJson(LastEvent instance) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'content': instance.content,
  'vibes': instance.vibes,
  'share_type': instance.shareType,
  'like_count': instance.likeCount,
  'comment_count': instance.commentCount,
  'share_count': instance.shareCount,
  'save_count': instance.saveCount,
  'image': instance.image,
  'audio': instance.audio,
  'audio_name': instance.audioName,
  'time': instance.time,
  'is_liked': instance.isLiked,
  'is_saved': instance.isSaved,
  'user': instance.user,
  'going': instance.going,
  'event': instance.event,
};

Event _$EventFromJson(Map<String, dynamic> json) =>
    Event()
      ..eventTitle = json['event_title'] as String?
      ..hostName = json['host_name'] as String?
      ..tagline = json['tagline'] as String?
      ..eventDate = json['event_date'] as String?
      ..eventStartTime = json['event_start_time'] as String?
      ..eventEndTime = json['event_end_time'] as String?
      ..location = json['location'] as String?
      ..latitude = json['latitude'] as String?
      ..longitude = json['longitude'] as String?
      ..shortDescription = json['short_description'] as String?
      ..additionalPoints = json['additional_points'] as String?;

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'event_title': instance.eventTitle,
  'host_name': instance.hostName,
  'tagline': instance.tagline,
  'event_date': instance.eventDate,
  'event_start_time': instance.eventStartTime,
  'event_end_time': instance.eventEndTime,
  'location': instance.location,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'short_description': instance.shortDescription,
  'additional_points': instance.additionalPoints,
};

User _$UserFromJson(Map<String, dynamic> json) =>
    User()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..username = json['username'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'username': instance.username,
  'image': instance.image,
};

Vibe _$VibeFromJson(Map<String, dynamic> json) =>
    Vibe()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..image = json['image'] as String?
      ..status = (json['status'] as num?)?.toInt()
      ..createdAt =
          json['created_at'] == null
              ? null
              : DateTime.parse(json['created_at'] as String)
      ..updatedAt =
          json['updated_at'] == null
              ? null
              : DateTime.parse(json['updated_at'] as String);

Map<String, dynamic> _$VibeToJson(Vibe instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
  'status': instance.status,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
