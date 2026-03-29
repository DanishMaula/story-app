import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:story_app/data/api/http_service.dart';
import 'package:story_app/data/local/auth_service.dart';
import 'package:story_app/l10n/app_localizations.dart';
import 'package:story_app/static/add_story_result_state.dart';
import 'package:story_app/utils/ui_helper.dart';

class AddStoryProvider extends ChangeNotifier {
  final HttpService _httpService;
  final AuthService _authService;

  AddStoryProvider(this._httpService, this._authService);

  XFile? imageFile;
  String? imagePath;

  AddStoryResultState _resultState = AddStoryNoneState();

  AddStoryResultState get resultState => _resultState;

  void setImageFile(XFile file) {
    imageFile = file;
    notifyListeners();
  }

  void setImagePath(String path) {
    imagePath = path;
    notifyListeners();
  }

  Future<bool> uploadStory({required String description}) async {
    if (imagePath == null || imagePath!.isEmpty) {
      _resultState = AddStoryErrorState('Foto wajib dipilih');
      notifyListeners();
      return false;
    }

    _resultState = AddStoryLoadingState();
    notifyListeners();

    try {
      final token = await _authService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = AddStoryErrorState('tokenNotFound');
        notifyListeners();
        return false;
      }

      final response = await _httpService.addStory(
        token: token,
        description: description,
        photo: File(imagePath!),
      );

      _resultState = AddStorySuccessState(response.message);
      notifyListeners();
      return true;
    } on SocketException catch (e) {
      _resultState = AddStoryErrorState(parseErrorMessage(e));
      notifyListeners();
      return false;
    } on Exception catch (e) {
      _resultState = AddStoryErrorState(parseErrorMessage(e));
      notifyListeners();
      return false;
    }
  }

  void clearState() {
    imageFile = null;
    imagePath = null;
    _resultState = AddStoryNoneState();
    notifyListeners();
  }

  Future<void> pickImageFromGallery(BuildContext context) async {
    final isMacOS = defaultTargetPlatform == TargetPlatform.macOS;
    final isLinux = defaultTargetPlatform == TargetPlatform.linux;
    if (isMacOS || isLinux) return;

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      if (!isValidImageFile(pickedFile.path) ||
          !isImageSizeValid(pickedFile.path)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.invalidImageFile),
            ),
          );
        }
        return;
      }

      setImageFile(pickedFile);
      setImagePath(pickedFile.path);
    }
  }

  Future<void> pickImageFromCamera(BuildContext context) async {
    final isAndroid = defaultTargetPlatform == TargetPlatform.android;
    final isiOS = defaultTargetPlatform == TargetPlatform.iOS;
    final isNotMobile = !(isAndroid || isiOS);
    if (isNotMobile) return;

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      if (!isValidImageFile(pickedFile.path) ||
          !isImageSizeValid(pickedFile.path)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.invalidImageFile),
            ),
          );
        }
        return;
      }

      setImageFile(pickedFile);
      setImagePath(pickedFile.path);
    }
  }
}
