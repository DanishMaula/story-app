import 'package:story_app/data/model/story/story.dart';

class DetailStoryResponse {
  final bool error;
  final String message;
  final Story story;

  DetailStoryResponse({
    required this.error,
    required this.message,
    required this.story,
  });

  factory DetailStoryResponse.fromJson(Map<String, dynamic> json) {
    return DetailStoryResponse(
      error: json['error'] as bool,
      message: json['message'] as String,
      story: Story.fromJson(json['story'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {'error': error, 'message': message, 'story': story.toJson()};
  }
}
