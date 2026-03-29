import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:story_app/data/api/http_service.dart';
import 'package:story_app/data/local/auth_service.dart';
import 'package:story_app/static/story_list_result_state.dart';
import 'package:story_app/utils/ui_helper.dart';

class StoryListProvider extends ChangeNotifier {
  final HttpService _httpService;
  final AuthService _authService;

  StoryListProvider(this._httpService, this._authService);

  StoryListResultState _resultState = StoryListtNoneState();

  StoryListResultState get resultState => _resultState;

  Future<void> getAllStories() async {
    try {
      _resultState = StoryListLoadingState();
      notifyListeners();

      final token = await _authService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = StoryListErrorState('tokenNotFound');
        notifyListeners();
        return;
      }

      final result = await _httpService.getAllStories(token: token);

      if (result.error) {
        _resultState = StoryListErrorState(result.message);
        notifyListeners();
      } else {
        _resultState = StoryListLoadedState(result.listStory);
        notifyListeners();
      }
    } on SocketException catch (e) {
      _resultState = StoryListErrorState(parseErrorMessage(e));
      notifyListeners();
    } on Exception catch (e) {
      _resultState = StoryListErrorState(parseErrorMessage(e));
      notifyListeners();
    }
  }
}
