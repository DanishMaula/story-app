import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/config/localization/l10n/app_localizations.dart';
import 'package:story_app/features/story/presentation/provider/story_detail_provider.dart';
import 'package:story_app/config/static/story_detail_result_state.dart';
import 'package:story_app/config/style/colors/story_colors.dart';
import 'package:story_app/features/story/presentation/widgets/detail_body.dart';

class DetailStoryScreen extends StatefulWidget {
  final String storyId;

  const DetailStoryScreen({super.key, required this.storyId});

  @override
  State<DetailStoryScreen> createState() => _DetailStoryScreenState();
}

class _DetailStoryScreenState extends State<DetailStoryScreen> {
  @override
  void initState() {
    super.initState();
    final provider = context.read<StoryDetailProvider>();
    Future.microtask(() {
      provider.getStoryDetail(widget.storyId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Localizations.override(
          context: context,
          locale: const Locale('en'),
          child: Builder(
            builder: (context) {
              return Text(AppLocalizations.of(context)!.storyDetail);
            },
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              StoryColors.secondary.color.withValues(alpha: 0.08),
              theme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: Consumer<StoryDetailProvider>(
          builder: (context, provider, child) {
            final state = provider.resultState;

            if (state is StoryDetailLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is StoryDetailErrorState) {
              return _buildErrorState(
                context,
                message: state.error,
                onRetry: () => provider.getStoryDetail(widget.storyId),
              );
            }

            if (state is StoryDetailNoInternetState) {
              return _buildErrorState(
                context,
                message: state.message,
                onRetry: () => provider.getStoryDetail(widget.storyId),
              );
            }

            if (state is StoryDetailLoadedState) {
              final story = state.data;

              return DetailBody(story: story);
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context, {
    required String message,
    required VoidCallback onRetry,
  }) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;

    String displayMessage;
    if (message == 'noInternetConnection') {
      displayMessage = appLocalization.noInternetConnection;
    } else if (message == 'serverError') {
      displayMessage = appLocalization.serverError;
    } else if (message == 'tokenNotFound') {
      displayMessage = appLocalization.tokenNotFound;
    } else if (message == 'unknownError') {
      displayMessage = appLocalization.unknownError;
    } else {
      displayMessage = message;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              appLocalization.failedLoadingDetail,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              displayMessage,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: Text(appLocalization.tryAgain),
            ),
          ],
        ),
      ),
    );
  }
}
