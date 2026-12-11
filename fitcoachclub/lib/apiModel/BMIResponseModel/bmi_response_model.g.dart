// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bmi_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BmiResponseModel _$BmiResponseModelFromJson(Map<String, dynamic> json) =>
    BmiResponseModel(
      status: json['_status'] as bool?,
      message: json['_message'] as String?,
      data:
          json['_data'] == null
              ? null
              : Data.fromJson(json['_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BmiResponseModelToJson(BmiResponseModel instance) =>
    <String, dynamic>{
      '_status': instance.status,
      '_message': instance.message,
      '_data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  weight: json['weight'] as String?,
  bmi: (json['bmi'] as num?)?.toDouble(),
  bodyFat: (json['body_fat'] as num?)?.toDouble(),
  muscleMass: (json['muscle_mass'] as num?)?.toDouble(),
  skeletalMuscle: (json['skeletal_muscle'] as num?)?.toDouble(),
  boneMass: (json['bone_mass'] as num?)?.toDouble(),
  hydration: (json['hydration'] as num?)?.toDouble(),
  visceralFat: (json['visceral_fat'] as num?)?.toDouble(),
  protein: (json['protein'] as num?)?.toDouble(),
  subcutaneousFat: (json['subcutaneous_fat'] as num?)?.toDouble(),
  metabolicAge: (json['metabolic_age'] as num?)?.toDouble(),
  bodyAge: (json['body_age'] as num?)?.toDouble(),
  bmr: (json['BMR'] as num?)?.toDouble(),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'weight': instance.weight,
  'bmi': instance.bmi,
  'body_fat': instance.bodyFat,
  'muscle_mass': instance.muscleMass,
  'skeletal_muscle': instance.skeletalMuscle,
  'bone_mass': instance.boneMass,
  'hydration': instance.hydration,
  'visceral_fat': instance.visceralFat,
  'protein': instance.protein,
  'subcutaneous_fat': instance.subcutaneousFat,
  'metabolic_age': instance.metabolicAge,
  'body_age': instance.bodyAge,
  'BMR': instance.bmr,
};
