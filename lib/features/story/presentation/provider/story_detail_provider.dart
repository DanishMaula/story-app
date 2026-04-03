import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:story_app/features/story/data/remote/story_service.dart';
import 'package:story_app/features/auth/data/local/auth_local_service.dart';
import 'package:story_app/config/static/story_detail_result_state.dart';
import 'package:story_app/utils/ui_helper.dart';

class StoryDetailProvider extends ChangeNotifier {
  final StoryService _storyService;
  final AuthLocalService _authLocalService;

  StoryDetailProvider(this._storyService, this._authLocalService);

  StoryDetailResultState _resultState = StoryDetailNoneState();

  StoryDetailResultState get resultState => _resultState;

  Future<void> getStoryDetail(String storyId) async {
    try {
      _resultState = StoryDetailLoadingState();
      notifyListeners();

      final token = await _authLocalService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = StoryDetailErrorState('tokenNotFound');
        notifyListeners();
        return;
      }
      final result = await _storyService.getStoryDetail(
        token: token,
        storyId: storyId,
      );

      if (result.error) {
        _resultState = StoryDetailErrorState(result.message);
        notifyListeners();
      } else {
        _resultState = StoryDetailLoadedState(result.story);
        notifyListeners();
      }
    } on SocketException catch (e) {
      _resultState = StoryDetailErrorState(parseErrorMessage(e));
      notifyListeners();
    } on Exception catch (e) {
      _resultState = StoryDetailErrorState(parseErrorMessage(e));
      notifyListeners();
    }
  }
}
