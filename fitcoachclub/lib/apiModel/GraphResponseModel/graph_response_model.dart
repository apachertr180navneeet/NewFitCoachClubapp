import 'package:json_annotation/json_annotation.dart';
part 'graph_response_model.g.dart';

@JsonSerializable()
class GraphResponseModel {
  @JsonKey(name: "_status")
  bool? status;
  @JsonKey(name: "_message")
  String? message;
  @JsonKey(name: "_data")
  List<Datum>? data;

  GraphResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory GraphResponseModel.fromJson(Map<String, dynamic> json) => _$GraphResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GraphResponseModelToJson(this);
}

@JsonSerializable()
class Datum {
  @JsonKey(name: "date")
  DateTime? date;
  @JsonKey(name: "weight")
  String? weight;

  Datum({
    this.date,
    this.weight,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}
