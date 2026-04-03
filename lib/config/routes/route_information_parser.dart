import 'package:flutter/material.dart';
import 'package:story_app/config/localization/page_configuration.dart';

class MyRouteInformationParser
    extends RouteInformationParser<PageConfiguration> {
  @override
  Future<PageConfiguration> parseRouteInformation(
    RouteInformation routeInformation,
  ) async {
    final uri = routeInformation.uri;

    if (uri.pathSegments.isEmpty) {
      return HomePageConfig();
    }

    if (uri.pathSegments.length == 1) {
      switch (uri.pathSegments.first) {
        case 'login':
          return LoginPageConfig();
        case 'register':
          return RegisterPageConfig();
        case 'splash':
          return SplashPageConfig();
        case 'home':
          return HomePageConfig();
        default:
          return UnknownPageConfig();
      }
    }

    if (uri.pathSegments.length == 2) {
      if (uri.pathSegments.first == 'stories') {
        if (uri.pathSegments[1] == 'add') {
          return AddStoryPageConfig();
        }
        return DetailPageConfig(uri.pathSegments[1]);
      }
    }

    return UnknownPageConfig();
  }

  @override
  RouteInformation? restoreRouteInformation(PageConfiguration configuration) {
    return switch (configuration) {
      SplashPageConfig() => RouteInformation(uri: Uri(path: '/splash')),
      LoginPageConfig() => RouteInformation(uri: Uri(path: '/login')),
      RegisterPageConfig() => RouteInformation(uri: Uri(path: '/register')),
      HomePageConfig() => RouteInformation(uri: Uri(path: '/home')),
      AddStoryPageConfig() => RouteInformation(uri: Uri(path: '/stories/add')),
      DetailPageConfig() => RouteInformation(
        uri: Uri(path: '/stories/${configuration.storyId}'),
      ),
      MapPageConfig() => RouteInformation(uri: Uri(path: '/stories/map')),
      ImageSourceDialogPageConfig() => null,
      UnknownPageConfig() => RouteInformation(uri: Uri(path: '/404')),
    };
  }
}
