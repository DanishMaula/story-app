import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:story_app/features/story/data/models/story/story.dart';

part 'all_stories_response.freezed.dart';
part 'all_stories_response.g.dart';

@freezed
abstract class AllStoriesResponse with _$AllStoriesResponse {
  const factory AllStoriesResponse({
    required bool error,
    required String message,
    required List<Story> listStory,
  }) = _AllStoriesResponse;

  factory AllStoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$AllStoriesResponseFromJson(json);
}
