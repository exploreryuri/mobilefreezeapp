import 'package:json_annotation/json_annotation.dart';

part 'favorite_status_dto.g.dart';

@JsonSerializable()
class FavoriteStatusDto {
  final bool favorited;

  @JsonKey(name: 'favorites_count')
  final int favoritesCount;

  FavoriteStatusDto({
    required this.favorited,
    required this.favoritesCount,
  });

  factory FavoriteStatusDto.fromJson(Map<String, dynamic> json)
    => _$FavoriteStatusDtoFromJson(json);

  Map<String, dynamic> toJson() => _$FavoriteStatusDtoToJson(this);
}
