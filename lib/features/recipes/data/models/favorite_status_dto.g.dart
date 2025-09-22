// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_status_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteStatusDto _$FavoriteStatusDtoFromJson(Map<String, dynamic> json) =>
    FavoriteStatusDto(
      favorited: json['favorited'] as bool,
      favoritesCount: (json['favorites_count'] as num).toInt(),
    );

Map<String, dynamic> _$FavoriteStatusDtoToJson(FavoriteStatusDto instance) =>
    <String, dynamic>{
      'favorited': instance.favorited,
      'favorites_count': instance.favoritesCount,
    };
