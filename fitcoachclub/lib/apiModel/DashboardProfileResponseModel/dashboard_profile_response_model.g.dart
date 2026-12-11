// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_profile_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardProfileResponseModel _$DashboardProfileResponseModelFromJson(
  Map<String, dynamic> json,
) => DashboardProfileResponseModel(
  status: json['_status'] as bool?,
  message: json['_message'] as String?,
  mealType:
      json['mealType'] == null
          ? null
          : MealType.fromJson(json['mealType'] as Map<String, dynamic>),
  overallWeightDifference:
      (json['overall_weight_difference'] as num?)?.toDouble(),
  currentWeight: json['current_weight'] as String?,
  goalWeight: json['goal_weight'] as String?,
  days: (json['days'] as num?)?.toInt(),
  tagline: json['_tagline'] as String?,
);

Map<String, dynamic> _$DashboardProfileResponseModelToJson(
  DashboardProfileResponseModel instance,
) => <String, dynamic>{
  '_status': instance.status,
  '_message': instance.message,
  '_tagline': instance.tagline,
  'mealType': instance.mealType,
  'overall_weight_difference': instance.overallWeightDifference,
  'current_weight': instance.currentWeight,
  'goal_weight': instance.goalWeight,
  'days': instance.days,
};

MealType _$MealTypeFromJson(Map<String, dynamic> json) =>
    MealType(id: (json['id'] as num?)?.toInt(), name: json['name'] as String?);

Map<String, dynamic> _$MealTypeToJson(MealType instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
