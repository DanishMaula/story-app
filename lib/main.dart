import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/common.dart';
import 'package:story_app/features/story/data/remote/story_service.dart';
import 'package:story_app/features/auth/data/local/auth_local_service.dart';
import 'package:story_app/features/auth/data/remote/auth_service.dart';
import 'package:story_app/features/story/presentation/provider/add_story_provider.dart';
import 'package:story_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:story_app/features/story/presentation/provider/story_detail_provider.dart';
import 'package:story_app/features/story/presentation/provider/story_list_provider.dart';
import 'package:story_app/config/localization/provider/localization_provider.dart';
import 'package:story_app/config/routes/route_information_parser.dart';
import 'package:story_app/config/routes/router_delegate.dart';
import 'package:story_app/config/style/theme/story_theme.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final AuthLocalService _authLocalService = AuthLocalService();
  final StoryService _storyService = StoryService();
  late final MyRouterDelegate _routerDelegate = MyRouterDelegate(
    _authLocalService,
  );
  final MyRouteInformationParser _routeInformationParser =
      MyRouteInformationParser();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthLocalService>(create: (_) => _authLocalService),
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<StoryService>(create: (_) => _storyService),
        ChangeNotifierProvider(
          create: (context) => AuthProvider(
            context.read<AuthLocalService>(),
            authService: context.read<AuthService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => StoryListProvider(
            context.read<StoryService>(),
            context.read<AuthLocalService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => StoryDetailProvider(
            context.read<StoryService>(),
            context.read<AuthLocalService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => AddStoryProvider(
            context.read<StoryService>(),
            context.read<AuthLocalService>(),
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
