import 'package:json_annotation/json_annotation.dart';
part 'dashboard_profile_response_model.g.dart';

@JsonSerializable()
class DashboardProfileResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_tagline")
  String? tagline;
  @JsonKey(name: "mealType")
  MealType? mealType;
  @JsonKey(name: "overall_weight_difference")
  double? overallWeightDifference;
  @JsonKey(name: "current_weight")
  String? currentWeight;
  @JsonKey(name: "goal_weight")
  String? goalWeight;
 @JsonKey(name: "days")
  int? days;

  DashboardProfileResponseModel({
    this.status,
    this.message,
    this.mealType,
    this.overallWeightDifference,
    this.currentWeight,
    this.goalWeight,
    this.days,
    this.tagline,
  });

  factory DashboardProfileResponseModel.fromJson(Map<String, dynamic> json) => _$DashboardProfileResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardProfileResponseModelToJson(this);
}

@JsonSerializable()
class MealType {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;

  MealType({
    this.id,
    this.name,
  });

  factory MealType.fromJson(Map<String, dynamic> json) => _$MealTypeFromJson(json);

  Map<String, dynamic> toJson() => _$MealTypeToJson(this);
}
