import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:story_app/features/story/data/models/story/story.dart';

part 'detail_story_response.freezed.dart';
part 'detail_story_response.g.dart';

@freezed
abstract class DetailStoryResponse with _$DetailStoryResponse {
  const factory DetailStoryResponse({
    required bool error,
    required String message,
    required Story story,
  }) = _DetailStoryResponse;

  factory DetailStoryResponse.fromJson(Map<String, dynamic> json) =>
      _$DetailStoryResponseFromJson(json);
}
