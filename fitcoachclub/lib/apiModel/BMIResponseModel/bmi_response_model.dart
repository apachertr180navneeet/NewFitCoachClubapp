import 'package:json_annotation/json_annotation.dart';
part 'bmi_response_model.g.dart';

@JsonSerializable()
class BmiResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  BmiResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory BmiResponseModel.fromJson(Map<String, dynamic> json) => _$BmiResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$BmiResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "weight")
  String? weight;
  @JsonKey(name: "bmi")
  double? bmi;
  @JsonKey(name: "body_fat")
  double? bodyFat;
  @JsonKey(name: "muscle_mass")
  double? muscleMass;
  @JsonKey(name: "skeletal_muscle")
  double? skeletalMuscle;
  @JsonKey(name: "bone_mass")
  double? boneMass;
  @JsonKey(name: "hydration")
  double? hydration;
  @JsonKey(name: "visceral_fat")
  double? visceralFat;
  @JsonKey(name: "protein")
  double? protein;
  @JsonKey(name: "subcutaneous_fat")
  double? subcutaneousFat;
  @JsonKey(name: "metabolic_age")
  double? metabolicAge;
  @JsonKey(name: "body_age")
  double? bodyAge;
  @JsonKey(name: "BMR")
  double? bmr;

  Data({
    this.weight,
    this.bmi,
    this.bodyFat,
    this.muscleMass,
    this.skeletalMuscle,
    this.boneMass,
    this.hydration,
    this.visceralFat,
    this.protein,
    this.subcutaneousFat,
    this.metabolicAge,
    this.bodyAge,
    this.bmr,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
