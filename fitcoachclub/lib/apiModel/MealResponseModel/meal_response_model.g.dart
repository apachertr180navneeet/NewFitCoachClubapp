// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealResponseModel _$MealResponseModelFromJson(Map<String, dynamic> json) =>
    MealResponseModel(
      status: json['_status'] as bool?,
      message: json['_message'] as String?,
      data:
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MealResponseModelToJson(MealResponseModel instance) =>
    <String, dynamic>{
      '_status': instance.status,
      '_message': instance.message,
      '_data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  image: json['image'] as String?,
  description:
      (json['description'] as List<dynamic>?)
          ?.map((e) => Description.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
  'description': instance.description,
};

Description _$DescriptionFromJson(Map<String, dynamic> json) => Description(
  title: json['title'] as String?,
  time: json['time'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$DescriptionToJson(Description instance) =>
    <String, dynamic>{
      'title': instance.title,
      'time': instance.time,
      'description': instance.description,
    };
