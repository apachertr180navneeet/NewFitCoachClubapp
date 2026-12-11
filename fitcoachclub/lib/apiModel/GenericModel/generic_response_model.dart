import 'package:json_annotation/json_annotation.dart';
part 'generic_response_model.g.dart';

@JsonSerializable()
class GenericResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;

  GenericResponseModel();

  factory GenericResponseModel.fromJson(Map<String, dynamic> json) => _$GenericResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GenericResponseModelToJson(this);
}
