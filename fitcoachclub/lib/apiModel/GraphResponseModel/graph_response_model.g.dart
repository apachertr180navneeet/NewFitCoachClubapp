// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'graph_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GraphResponseModel _$GraphResponseModelFromJson(Map<String, dynamic> json) =>
    GraphResponseModel(
      status: json['_status'] as bool?,
      message: json['_message'] as String?,
      data:
          (json['_data'] as List<dynamic>?)
              ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$GraphResponseModelToJson(GraphResponseModel instance) =>
    <String, dynamic>{
      '_status': instance.status,
      '_message': instance.message,
      '_data': instance.data,
    };

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  weight: json['weight'] as String?,
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'date': instance.date?.toIso8601String(),
  'weight': instance.weight,
};
