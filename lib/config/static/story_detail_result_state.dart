import 'package:story_app/features/story/data/models/story/story.dart';

sealed class StoryDetailResultState {}

class StoryDetailNoneState extends StoryDetailResultState {}

class StoryDetailLoadingState extends StoryDetailResultState {}

class StoryDetailErrorState extends StoryDetailResultState {
  final String error;

  StoryDetailErrorState(this.error);
}

class StoryDetailNoInternetState extends StoryDetailResultState {
  final String message;

  StoryDetailNoInternetState(this.message);
}

class StoryDetailLoadedState extends StoryDetailResultState {
  final Story data;

  StoryDetailLoadedState(this.data);
}
