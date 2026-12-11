import 'package:json_annotation/json_annotation.dart';
part 'body_composition_response_model.g.dart';

@JsonSerializable()
class BodyCompositionResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "overallScore")
  double? overallScore;
  @JsonKey(name: "_data")
  List<Datum>? data;

  BodyCompositionResponseModel({
    this.status,
    this.message,
    this.overallScore,
    this.data,
  });

  factory BodyCompositionResponseModel.fromJson(Map<String, dynamic> json) => _$BodyCompositionResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$BodyCompositionResponseModelToJson(this);
}

@JsonSerializable()
class Datum {
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "value")
  double? value;
  @JsonKey(name: "min")
  int? min;
  @JsonKey(name: "max")
  int? max;
  @JsonKey(name: "percentage")
  double? percentage;
  @JsonKey(name: "status")
  String? status;

  Datum({
    this.name,
    this.value,
    this.min,
    this.max,
    this.percentage,
    this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}
