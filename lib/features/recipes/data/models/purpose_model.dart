// lib/features/recipes/data/models/purpose_model.dart
import 'package:json_annotation/json_annotation.dart';

part 'purpose_model.g.dart';

@JsonSerializable()
class PurposeModel {
  final int id;
  final String name;

  PurposeModel({required this.id, required this.name});

  factory PurposeModel.fromJson(Map<String, dynamic> json) => _$PurposeModelFromJson(json);
  Map<String, dynamic> toJson() => _$PurposeModelToJson(this);
}
