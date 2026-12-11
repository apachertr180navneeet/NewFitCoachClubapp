import 'package:json_annotation/json_annotation.dart';
part 'recipe_details_response_model.g.dart';

@JsonSerializable()
class RecipeDetailsResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  Data? data;

  RecipeDetailsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory RecipeDetailsResponseModel.fromJson(Map<String, dynamic> json) => _$RecipeDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeDetailsResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "dish_type_id")
  int? dishTypeId;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "slug")
  String? slug;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "order")
  int? order;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "created_by")
  int? createdBy;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;
  @JsonKey(name: "deleted_at")
  dynamic deletedAt;
  @JsonKey(name: "dish_type")
  DishType? dishType;

  Data({
    this.id,
    this.dishTypeId,
    this.name,
    this.slug,
    this.image,
    this.description,
    this.order,
    this.status,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.dishType,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class DishType {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;

  DishType({
    this.id,
    this.name,
  });

  factory DishType.fromJson(Map<String, dynamic> json) => _$DishTypeFromJson(json);

  Map<String, dynamic> toJson() => _$DishTypeToJson(this);
}
