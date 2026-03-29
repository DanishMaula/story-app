import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/common.dart';
import 'package:story_app/data/api/http_service.dart';
import 'package:story_app/data/local/auth_service.dart';
import 'package:story_app/providers/add_story/add_story_provider.dart';
import 'package:story_app/providers/auth/auth_provider.dart';
import 'package:story_app/providers/detail/story_detail_provider.dart';
import 'package:story_app/providers/home/story_list_provider.dart';
import 'package:story_app/providers/localization/localization_provider.dart';
import 'package:story_app/routes/route_information_parser.dart';
import 'package:story_app/routes/router_delegate.dart';
import 'package:story_app/style/theme/story_theme.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final AuthService _authService = AuthService();
  final HttpService _httpService = HttpService();
  late final MyRouterDelegate _routerDelegate = MyRouterDelegate(_authService);
  final MyRouteInformationParser _routeInformationParser =
      MyRouteInformationParser();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => _authService),
        Provider<HttpService>(create: (_) => _httpService),
        ChangeNotifierProvider(
          create: (context) => AuthProvider(
            context.read<AuthService>(),
            httpService: context.read<HttpService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => StoryListProvider(
            context.read<HttpService>(),
            context.read<AuthService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => StoryDetailProvider(
            context.read<HttpService>(),
            context.read<AuthService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => AddStoryProvider(
            context.read<HttpService>(),
            context.read<AuthService>(),
          ),
        ),
        ChangeNotifierProvider(create: (context) => LocalizationProvider()),
      ],
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            routerDelegate: _routerDelegate,
            routeInformationParser: _routeInformationParser,
            debugShowCheckedModeBanner: false,
            theme: StoryTheme.lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: context.watch<LocalizationProvider>().locale,
            backButtonDispatcher: RootBackButtonDispatcher(),
          );
        },
      ),
    );
  }
}
