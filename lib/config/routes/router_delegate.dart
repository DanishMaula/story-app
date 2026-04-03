import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/features/auth/data/local/auth_local_service.dart';
import 'package:story_app/config/localization/page_configuration.dart';
import 'package:story_app/features/story/presentation/provider/story_list_provider.dart';
import 'package:story_app/features/story/presentation/screen/add_story_screen.dart';
import 'package:story_app/features/story/presentation/widgets/image_source_dialog_screen.dart';
import 'package:story_app/features/story/presentation/screen/detail_story_screen.dart';
import 'package:story_app/features/story/presentation/screen/home_screen.dart';
import 'package:story_app/features/auth/presentation/screen/login_screen.dart';
import 'package:story_app/features/story/presentation/screen/map_screen.dart';
import 'package:story_app/features/auth/presentation/screen/register_screen.dart';
import 'package:story_app/config/presentation/screen/splash_screen.dart';
import 'package:story_app/config/presentation/screen/unknown_screen.dart';
import 'package:story_app/features/story/presentation/provider/add_story_provider.dart';

class TransparentPage extends Page {
  final Widget child;

  const TransparentPage({required this.child, super.key});

  @override
  Route createRoute(BuildContext context) {
    return PageRouteBuilder(
      settings: this,
      pageBuilder: (context, animation, secondaryAnimation) {
        return Material(type: MaterialType.transparency, child: child);
      },
      opaque: false,
    );
  }
}

class MyRouterDelegate extends RouterDelegate<PageConfiguration>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin {
  final GlobalKey<NavigatorState> _navigatorKey;
  final AuthLocalService _authLocalService;

  MyRouterDelegate(this._authLocalService)
    : _navigatorKey = GlobalKey<NavigatorState>() {
    _initialize();
  }

  Future<void> _initialize() async {
    isLoggedIn = await _authLocalService.isLoggedIn();
    notifyListeners();
  }

  bool? isLoggedIn;
  bool isRegister = false;
  bool isUnknown = false;
  String? selectedStoryId;
  bool isAddStory = false;
  bool isMap = false;
  bool isImageSourceDialogOpen = false;

  @override
  PageConfiguration? get currentConfiguration {
    if (isUnknown) return UnknownPageConfig();
    if (isLoggedIn == null) return SplashPageConfig();
    if (selectedStoryId != null) return DetailPageConfig(selectedStoryId!);
    if (isAddStory) return AddStoryPageConfig();
    if (isLoggedIn == true) return HomePageConfig();
    if (isRegister) return RegisterPageConfig();
    return LoginPageConfig();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: _buildPages(context),
      onDidRemovePage: (page) {
        if (page.key == const ValueKey('RegisterPage')) {
          isRegister = false;
          notifyListeners();
        }
        if (page.key == const ValueKey('AddStoryPage')) {
          isAddStory = false;
          notifyListeners();
        }
        if (page.key == const ValueKey('MapPage')) {
          isMap = false;
          notifyListeners();
        }
        if (page.key == const ValueKey('ImageSourceDialogPage')) {
          isImageSourceDialogOpen = false;
          notifyListeners();
        }
        if (selectedStoryId != null &&
            page.key == ValueKey('DetailPage-$selectedStoryId')) {
          selectedStoryId = null;
          notifyListeners();
        }
      },
    );
  }

  @override
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  @override
  Future<void> setNewRoutePath(PageConfiguration configuration) async {
    switch (configuration) {
      case UnknownPageConfig():
        isUnknown = true;
      case SplashPageConfig():
        isUnknown = false;
        isLoggedIn = null;
      case RegisterPageConfig():
        isUnknown = false;
        isRegister = true;
      case LoginPageConfig():
        isUnknown = false;
        isRegister = false;
        isAddStory = false;
      case HomePageConfig():
        isUnknown = false;
        isRegister = false;
        isLoggedIn = true;
        isAddStory = false;
      case DetailPageConfig():
        isUnknown = false;
        isRegister = false;
        isLoggedIn = true;
        isAddStory = false;
        selectedStoryId = configuration.storyId;
      case AddStoryPageConfig():
        isMap = false;
      case MapPageConfig():
        isUnknown = false;
        isRegister = false;
        isLoggedIn = true;
        isMap = true;
        isAddStory = true;
        isUnknown = false;
        isRegister = false;
        isLoggedIn = true;
        selectedStoryId = null;
        isAddStory = true;
      case ImageSourceDialogPageConfig():
        isImageSourceDialogOpen = true;
    }
    notifyListeners();
  }

  List<Page> _buildPages(BuildContext context) {
    if (isUnknown) {
      return const [
        MaterialPage(key: ValueKey('UnknownPage'), child: UnknownScreen()),
      ];
    }

    if (isLoggedIn == null) {
      return const [
        MaterialPage(key: ValueKey('SplashPage'), child: SplashScreen()),
      ];
    }

    if (isLoggedIn == true) {
      final pages = <Page>[
        MaterialPage(
          key: const ValueKey('HomePage'),
          child: HomeScreen(
            onLogout: () async {
              await _authLocalService.clearLoginResult();
              isLoggedIn = false;
              selectedStoryId = null;
              isAddStory = false;
              notifyListeners();
            },
            onStoryTap: (storyId) {
              isAddStory = false;
              selectedStoryId = storyId;
              notifyListeners();
            },
            onAddStoryTap: () {
              selectedStoryId = null;
              isAddStory = true;
              notifyListeners();
            },
          ),
        ),
      ];

      if (isAddStory) {
        pages.add(
          MaterialPage(
            key: const ValueKey('AddStoryPage'),
            child: AddStoryScreen(
              onClose: () {
                isAddStory = false;
                isMap = false;
                notifyListeners();
              },
              onUploadSuccess: () {
                isAddStory = false;
                isMap = false;
                context.read<StoryListProvider>().getAllStories();
                notifyListeners();
              },
              onShowImageSourceDialog: () {
                isImageSourceDialogOpen = true;
                notifyListeners();
              },
              onOpenMap: () {
                isMap = true;
                notifyListeners();
              },
            ),
          ),
        );

        if (isMap) {
          pages.add(
            MaterialPage(
              key: const ValueKey('MapPage'),
              child: MapScreen(
                onClose: () {
                  isMap = false;
                  notifyListeners();
                },
                onLocationSelected: (lat, lon) {
                  context.read<AddStoryProvider>().setLocation(lat, lon);
                  isMap = false;
                  notifyListeners();
                },
              ),
            ),
          );
        }

        if (isImageSourceDialogOpen) {
          pages.add(
            TransparentPage(
              key: const ValueKey('ImageSourceDialogPage'),
              child: ImageSourceDialogScreen(
                onGallerySelected: () {
                  context.read<AddStoryProvider>().pickImageFromGallery(
                    context,
                  );
                },
                onCameraSelected: () {
                  context.read<AddStoryProvider>().pickImageFromCamera(context);
                },
                onClose: () {
                  isImageSourceDialogOpen = false;
                  notifyListeners();
                },
              ),
            ),
          );
        }
      }

      if (selectedStoryId != null) {
        pages.add(
          MaterialPage(
            key: ValueKey('DetailPage-$selectedStoryId'),
            child: DetailStoryScreen(storyId: selectedStoryId!),
          ),
        );
      }

      return pages;
    }

    return [
      MaterialPage(
        key: const ValueKey('LoginPage'),
        child: LoginScreen(
          onLoginSuccess: () {
            isLoggedIn = true;
            isRegister = false;
            isUnknown = false;
            notifyListeners();
          },
          onRegisterTap: () {
            isRegister = true;
            isUnknown = false;
            notifyListeners();
          },
        ),
      ),
      if (isRegister)
        MaterialPage(
          key: const ValueKey('RegisterPage'),
          child: RegisterScreen(
            onRegisterSuccess: () {
              isRegister = false;
              isUnknown = false;
              notifyListeners();
            },
            onLoginTap: () {
              isRegister = false;
              isUnknown = false;
              notifyListeners();
            },
          ),
        ),
    ];
  }
}
