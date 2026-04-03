import 'package:story_app/features/story/data/models/story/story.dart';

sealed class StoryListResultState {}

class StoryListtNoneState extends StoryListResultState {}

class StoryListLoadingState extends StoryListResultState {}

class StoryListErrorState extends StoryListResultState {
  final String message;

  StoryListErrorState(this.message);
}

class StoryListNoInternetState extends StoryListResultState {
  final String message;

  StoryListNoInternetState(this.message);
}

class StoryListLoadedState extends StoryListResultState {
  final List<Story> stories;

  StoryListLoadedState(this.stories);
}
