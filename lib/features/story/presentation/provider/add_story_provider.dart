import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart';
import 'package:story_app/features/story/data/remote/story_service.dart';
import 'package:story_app/features/auth/data/local/auth_local_service.dart';
import 'package:story_app/config/localization/l10n/app_localizations.dart';
import 'package:story_app/config/static/add_story_result_state.dart';
import 'package:story_app/utils/ui_helper.dart';

class AddStoryProvider extends ChangeNotifier {
  final StoryService _storyService;
  final AuthLocalService _authLocalService;

  AddStoryProvider(this._storyService, this._authLocalService);

  static const LatLng defaultMapLocation = LatLng(-6.8957473, 107.6337669);

  XFile? imageFile;
  String? imagePath;
  double? latitude;
  double? longitude;
  late LatLng initialMapLocation;
  bool isLoadingMapLocation = true;

  AddStoryResultState _resultState = AddStoryNoneState();

  AddStoryResultState get resultState => _resultState;

  Future<void> initializeMapLocation() async {
    try {
      final location = Location();
      late bool serviceEnabled;
      late PermissionStatus permissionGranted;
      late LocationData locationData;

      serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          initialMapLocation = defaultMapLocation;
          isLoadingMapLocation = false;
          notifyListeners();
          return;
        }
      }

      permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != PermissionStatus.granted) {
          initialMapLocation = defaultMapLocation;
          isLoadingMapLocation = false;
          notifyListeners();
          return;
        }
      }

      locationData = await location.getLocation();
      initialMapLocation = LatLng(
        locationData.latitude!,
        locationData.longitude!,
      );
      isLoadingMapLocation = false;
      notifyListeners();
    } catch (e) {
      initialMapLocation = defaultMapLocation;
      isLoadingMapLocation = false;
      notifyListeners();
    }
  }

  void setImageFile(XFile file) {
    imageFile = file;
    notifyListeners();
  }

  void setImagePath(String path) {
    imagePath = path;
    notifyListeners();
  }

  void setLocation(double lat, double lon) {
    latitude = lat;
    longitude = lon;
    notifyListeners();
  }

  void clearLocation() {
    latitude = null;
    longitude = null;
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
      final token = await _authLocalService.getToken();
      if (token == null || token.isEmpty) {
        _resultState = AddStoryErrorState('tokenNotFound');
        notifyListeners();
        return false;
      }

      final response = await _storyService.addStory(
        token: token,
        description: description,
        photo: File(imagePath!),
        lat: latitude,
        lon: longitude,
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
    latitude = null;
    longitude = null;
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
