// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_waves_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetWavesResponseModel _$GetWavesResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    GetWavesResponseModel()
      ..status = json['_status'] as bool?
      ..message = json['_message'] as String?
      ..data =
          (json['_data'] as List<dynamic>?)
              ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
              .toList()
      ..total = (json['total'] as num?)?.toInt()
      ..perPage = (json['per_page'] as num?)?.toInt()
      ..currentPage = (json['current_page'] as num?)?.toInt()
      ..lastPage = (json['last_page'] as num?)?.toInt();

Map<String, dynamic> _$GetWavesResponseModelToJson(
  GetWavesResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
  'total': instance.total,
  'per_page': instance.perPage,
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
};

Datum _$DatumFromJson(Map<String, dynamic> json) =>
    Datum()
      ..id = (json['id'] as num?)?.toInt()
      ..squadId = json['squad_id']
      ..type = $enumDecodeNullable(_$TypeEnumMap, json['type'])
      ..content = json['content'] as String?
      ..vibes =
          (json['vibes'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..shareType = $enumDecodeNullable(_$ShareTypeEnumMap, json['share_type'])
      ..likeCount = (json['like_count'] as num?)?.toInt()
      ..commentCount = (json['comment_count'] as num?)?.toInt()
      ..shareCount = (json['share_count'] as num?)?.toInt()
      ..saveCount = (json['save_count'] as num?)?.toInt()
      ..image =
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..audio = json['audio'] as String?
      ..audioName = json['audio_name'] as String?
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

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'id': instance.id,
  'squad_id': instance.squadId,
  'type': _$TypeEnumMap[instance.type],
  'content': instance.content,
  'vibes': instance.vibes,
  'share_type': _$ShareTypeEnumMap[instance.shareType],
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

const _$TypeEnumMap = {Type.drop: 'drop', Type.event: 'event'};

const _$ShareTypeEnumMap = {ShareType.city: 'city', ShareType.global: 'global'};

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
