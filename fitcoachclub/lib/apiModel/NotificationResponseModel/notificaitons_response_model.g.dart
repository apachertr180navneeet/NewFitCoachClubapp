// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notificaitons_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificaitonsResponseModel _$NotificaitonsResponseModelFromJson(
  Map<String, dynamic> json,
) => NotificaitonsResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  unreadNotification: (json['unread_notification'] as num?)?.toInt(),
  data:
      json['_data'] == null
          ? null
          : Data.fromJson(json['_data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NotificaitonsResponseModelToJson(
  NotificaitonsResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  'unread_notification': instance.unreadNotification,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  currentPage: (json['current_page'] as num?)?.toInt(),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
  firstPageUrl: json['first_page_url'] as String?,
  from: (json['from'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  lastPageUrl: json['last_page_url'] as String?,
  links:
      (json['links'] as List<dynamic>?)
          ?.map((e) => Link.fromJson(e as Map<String, dynamic>))
          .toList(),
  nextPageUrl: json['next_page_url'] as String?,
  path: json['path'] as String?,
  perPage: (json['per_page'] as num?)?.toInt(),
  prevPageUrl: json['prev_page_url'],
  to: (json['to'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'current_page': instance.currentPage,
  'data': instance.data,
  'first_page_url': instance.firstPageUrl,
  'from': instance.from,
  'last_page': instance.lastPage,
  'last_page_url': instance.lastPageUrl,
  'links': instance.links,
  'next_page_url': instance.nextPageUrl,
  'path': instance.path,
  'per_page': instance.perPage,
  'prev_page_url': instance.prevPageUrl,
  'to': instance.to,
  'total': instance.total,
};

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  id: (json['id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  senderId: (json['sender_id'] as num?)?.toInt(),
  dataId: json['data_id'],
  notificationType: (json['notification_type'] as num?)?.toInt(),
  notificationTitle: json['notification_title'] as String?,
  notificationText: json['notification_text'] as String?,
  senderName: json['sender_name'] as String?,
  receiverName: json['receiver_name'] as String?,
  status: (json['status'] as num?)?.toInt(),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'sender_id': instance.senderId,
  'data_id': instance.dataId,
  'notification_type': instance.notificationType,
  'notification_title': instance.notificationTitle,
  'notification_text': instance.notificationText,
  'sender_name': instance.senderName,
  'receiver_name': instance.receiverName,
  'status': instance.status,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

Link _$LinkFromJson(Map<String, dynamic> json) => Link(
  url: json['url'] as String?,
  label: json['label'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$LinkToJson(Link instance) => <String, dynamic>{
  'url': instance.url,
  'label': instance.label,
  'active': instance.active,
};
