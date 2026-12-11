// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  data:
      json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
  createdAt:
      json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'data': instance.data,
  'createdAt': instance.createdAt?.toIso8601String(),
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  year: (json['year'] as num?)?.toInt(),
  price: (json['price'] as num?)?.toDouble(),
  cpuModel: json['cpuModel'] as String?,
  hardDiskSize: json['hardDiskSize'] as String?,
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'year': instance.year,
  'price': instance.price,
  'cpuModel': instance.cpuModel,
  'hardDiskSize': instance.hardDiskSize,
};
