sealed class AddStoryResultState {}

class AddStoryNoneState extends AddStoryResultState {}

class AddStoryLoadingState extends AddStoryResultState {}

class AddStoryErrorState extends AddStoryResultState {
  final String message;

  AddStoryErrorState(this.message);
}

class AddStorySuccessState extends AddStoryResultState {
  final String message;

  AddStorySuccessState(this.message);
}
