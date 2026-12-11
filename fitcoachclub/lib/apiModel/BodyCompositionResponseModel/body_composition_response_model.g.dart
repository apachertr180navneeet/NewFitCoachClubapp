// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_composition_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BodyCompositionResponseModel _$BodyCompositionResponseModelFromJson(
  Map<String, dynamic> json,
) => BodyCompositionResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  overallScore: (json['overallScore'] as num?)?.toDouble(),
  data:
      (json['_data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$BodyCompositionResponseModelToJson(
  BodyCompositionResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  'overallScore': instance.overallScore,
  '_data': instance.data,
};

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  name: json['name'] as String?,
  value: (json['value'] as num?)?.toDouble(),
  min: (json['min'] as num?)?.toInt(),
  max: (json['max'] as num?)?.toInt(),
  percentage: (json['percentage'] as num?)?.toDouble(),
  status: json['status'] as String?,
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'name': instance.name,
  'value': instance.value,
  'min': instance.min,
  'max': instance.max,
  'percentage': instance.percentage,
  'status': instance.status,
};
