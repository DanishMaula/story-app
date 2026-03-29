import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/data/local/auth_service.dart';
import 'package:story_app/data/model/pages/page_configuration.dart';
import 'package:story_app/providers/home/story_list_provider.dart';
import 'package:story_app/screen/add_story/add_story_screen.dart';
import 'package:story_app/screen/add_story/image_source_dialog_screen.dart';
import 'package:story_app/screen/detail/detail_story_screen.dart';
import 'package:story_app/screen/home/home_screen.dart';
import 'package:story_app/screen/login/login_screen.dart';
import 'package:story_app/screen/register/register_screen.dart';
import 'package:story_app/screen/splash/splash_screen.dart';
import 'package:story_app/screen/unknown/unknown_screen.dart';
import 'package:story_app/providers/add_story/add_story_provider.dart';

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
  final AuthService _authService;

  MyRouterDelegate(this._authService)
    : _navigatorKey = GlobalKey<NavigatorState>() {
    _initialize();
  }

  Future<void> _initialize() async {
    isLoggedIn = await _authService.isLoggedIn();
    notifyListeners();
  }

  bool? isLoggedIn;
  bool isRegister = false;
  bool isUnknown = false;
  String? selectedStoryId;
  bool isAddStory = false;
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
              await _authService.clearLoginResult();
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
                notifyListeners();
              },
              onUploadSuccess: () {
                isAddStory = false;
                context.read<StoryListProvider>().getAllStories();
                notifyListeners();
              },
              onShowImageSourceDialog: () {
                isImageSourceDialogOpen = true;
                notifyListeners();
              },
            ),
          ),
        );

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
