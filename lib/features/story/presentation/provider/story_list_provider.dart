import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:story_app/features/story/data/remote/story_service.dart';
import 'package:story_app/features/auth/data/local/auth_local_service.dart';
import 'package:story_app/features/story/data/models/story/story.dart';
import 'package:story_app/config/static/story_list_result_state.dart';
import 'package:story_app/utils/ui_helper.dart';

class StoryListProvider extends ChangeNotifier {
  final StoryService _storyService;
  final AuthLocalService _authLocalService;

  StoryListProvider(this._storyService, this._authLocalService);

  StoryListResultState _resultState = StoryListtNoneState();

  StoryListResultState get resultState => _resultState;

  List<Story> _stories = [];

  int _currentPage = 1;
  final int _pageSize = 10;
  bool _hasMoreData = true;
  bool _isLoadingMore = false;

  List<Story> get stories => _stories;

  int get currentPage => _currentPage;

  bool get hasMoreData => _hasMoreData;

  bool get isLoadingMore => _isLoadingMore;

  Future<void> getAllStories() async {
    try {
      _resultState = StoryListLoadingState();
      notifyListeners();

      final token = await _authLocalService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = StoryListErrorState('tokenNotFound');
        notifyListeners();
        return;
      }

      final result = await _storyService.getAllStories(
        token: token,
        page: _currentPage,
        size: _pageSize,
      );

      if (result.error) {
        _resultState = StoryListErrorState(result.message);
        notifyListeners();
      } else {
        _stories = result.listStory;
        _hasMoreData = result.listStory.length == _pageSize;
        _resultState = StoryListLoadedState(_stories);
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

  Future<void> loadMoreStories() async {
    if (_isLoadingMore || !_hasMoreData) return;

    try {
      _isLoadingMore = true;
      notifyListeners();

      final token = await _authLocalService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = StoryListErrorState('tokenNotFound');
        notifyListeners();
        _isLoadingMore = false;
        return;
      }

      _currentPage++;
      final result = await _storyService.getAllStories(
        token: token,
        page: _currentPage,
        size: _pageSize,
      );

      if (result.error) {
        _resultState = StoryListErrorState(result.message);
        _currentPage--;
      } else {
        _stories = [..._stories, ...result.listStory];
        _hasMoreData = result.listStory.length == _pageSize;
        if (_resultState is StoryListLoadedState) {
          _resultState = StoryListLoadedState(_stories);
        }
      }
    } on SocketException catch (e) {
      _resultState = StoryListErrorState(parseErrorMessage(e));
      _currentPage--;
    } on Exception catch (e) {
      _resultState = StoryListErrorState(parseErrorMessage(e));
      _currentPage--;
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  void resetPagination() {
    _currentPage = 1;
    _stories = [];
    _hasMoreData = true;
    _isLoadingMore = false;
    _resultState = StoryListtNoneState();
    notifyListeners();
  }
}
