// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecipeResponseModel _$RecipeResponseModelFromJson(Map<String, dynamic> json) =>
    RecipeResponseModel(
      status: json['_status'] as bool?,
      message: json['_message'] as String?,
      data:
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecipeResponseModelToJson(
  RecipeResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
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
  nextPageUrl: json['next_page_url'],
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
  dishTypeId: (json['dish_type_id'] as num?)?.toInt(),
  name: json['name'] as String?,
  image: json['image'] as String?,
  dishType:
      json['dish_type'] == null
          ? null
          : DishType.fromJson(json['dish_type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'id': instance.id,
  'dish_type_id': instance.dishTypeId,
  'name': instance.name,
  'image': instance.image,
  'dish_type': instance.dishType,
};

DishType _$DishTypeFromJson(Map<String, dynamic> json) =>
    DishType(id: (json['id'] as num?)?.toInt(), name: json['name'] as String?);

Map<String, dynamic> _$DishTypeToJson(DishType instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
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
