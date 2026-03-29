import 'package:story_app/data/model/story/story.dart';

class AllStoriesResponse {
  final bool error;
  final String message;
  final List<Story> listStory;

  AllStoriesResponse({
    required this.error,
    required this.message,
    required this.listStory,
  });

  factory AllStoriesResponse.fromJson(Map<String, dynamic> json) {
    return AllStoriesResponse(
      error: json['error'] as bool,
      message: json['message'] as String,
      listStory: (json['listStory'] as List<dynamic>)
          .map((item) => Story.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'error': error,
      'message': message,
      'listStory': listStory.map((story) => story.toJson()).toList(),
    };
  }
}
