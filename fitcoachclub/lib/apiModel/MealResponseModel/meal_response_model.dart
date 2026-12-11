import 'package:json_annotation/json_annotation.dart';
part 'meal_response_model.g.dart';

@JsonSerializable()
class MealResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  MealResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory MealResponseModel.fromJson(Map<String, dynamic> json) => _$MealResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MealResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "description")
  List<Description>? description;

  Data({
    this.id,
    this.name,
    this.image,
    this.description,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Description {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "time")
  String? time;
  @JsonKey(name: "description")
  String? description;

  Description({
    this.title,
    this.time,
    this.description,
  });

  factory Description.fromJson(Map<String, dynamic> json) => _$DescriptionFromJson(json);

  Map<String, dynamic> toJson() => _$DescriptionToJson(this);
}
