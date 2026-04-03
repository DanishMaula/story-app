// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_story_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddStoryResponse _$AddStoryResponseFromJson(Map<String, dynamic> json) =>
    _AddStoryResponse(
      error: json['error'] as bool,
      message: json['message'] as String,
    );

Map<String, dynamic> _$AddStoryResponseToJson(_AddStoryResponse instance) =>
    <String, dynamic>{'error': instance.error, 'message': instance.message};
