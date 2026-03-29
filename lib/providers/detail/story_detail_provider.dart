import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:story_app/data/api/http_service.dart';
import 'package:story_app/data/local/auth_service.dart';
import 'package:story_app/static/story_detail_result_state.dart';
import 'package:story_app/utils/ui_helper.dart';

class StoryDetailProvider extends ChangeNotifier {
  final HttpService _httpService;
  final AuthService _authService;

  StoryDetailProvider(this._httpService, this._authService);

  StoryDetailResultState _resultState = StoryDetailNoneState();

  StoryDetailResultState get resultState => _resultState;

  Future<void> getStoryDetail(String storyId) async {
    try {
      _resultState = StoryDetailLoadingState();
      notifyListeners();

      final token = await _authService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = StoryDetailErrorState('tokenNotFound');
        notifyListeners();
        return;
      }
      final result = await _httpService.getStoryDetail(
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
