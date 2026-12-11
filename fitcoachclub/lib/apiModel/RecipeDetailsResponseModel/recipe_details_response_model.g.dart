// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecipeDetailsResponseModel _$RecipeDetailsResponseModelFromJson(
  Map<String, dynamic> json,
) => RecipeDetailsResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  data:
      json['_data'] == null
          ? null
          : Data.fromJson(json['_data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RecipeDetailsResponseModelToJson(
  RecipeDetailsResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  id: (json['id'] as num?)?.toInt(),
  dishTypeId: (json['dish_type_id'] as num?)?.toInt(),
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  image: json['image'] as String?,
  description: json['description'] as String?,
  order: (json['order'] as num?)?.toInt(),
  status: (json['status'] as num?)?.toInt(),
  createdBy: (json['created_by'] as num?)?.toInt(),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  deletedAt: json['deleted_at'],
  dishType:
      json['dish_type'] == null
          ? null
          : DishType.fromJson(json['dish_type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'dish_type_id': instance.dishTypeId,
  'name': instance.name,
  'slug': instance.slug,
  'image': instance.image,
  'description': instance.description,
  'order': instance.order,
  'status': instance.status,
  'created_by': instance.createdBy,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'deleted_at': instance.deletedAt,
  'dish_type': instance.dishType,
};

DishType _$DishTypeFromJson(Map<String, dynamic> json) =>
    DishType(id: (json['id'] as num?)?.toInt(), name: json['name'] as String?);

Map<String, dynamic> _$DishTypeToJson(DishType instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
