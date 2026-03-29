import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:provider/provider.dart';
import 'package:story_app/l10n/app_localizations.dart';
import 'package:story_app/providers/home/story_list_provider.dart';
import 'package:story_app/screen/home/flag_icon_widget.dart';
import 'package:story_app/static/story_list_result_state.dart';
import 'package:story_app/style/colors/story_colors.dart';

class HomeScreen extends StatefulWidget {
  final Future<void> Function() onLogout;
  final void Function(String storyId) onStoryTap;
  final VoidCallback onAddStoryTap;

  const HomeScreen({
    super.key,
    required this.onLogout,
    required this.onStoryTap,
    required this.onAddStoryTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<StoryListProvider>().getAllStories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onAddStoryTap,
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Localizations.override(
          context: context,
          locale: const Locale('en'),
          child: Builder(
            builder: (context) {
              return Text(AppLocalizations.of(context)!.homeTitle);
            },
          ),
        ),
        actions: [
          const FlagIconWidget(),

          IconButton(
            tooltip: AppLocalizations.of(context)!.logout,
            onPressed: () async {
              await widget.onLogout();
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              StoryColors.primary.color.withValues(alpha: 0.08),
              theme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: Consumer<StoryListProvider>(
          builder: (context, storyListProvider, child) {
            final state = storyListProvider.resultState;

            if (state is StoryListLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is StoryListErrorState) {
              return _buildErrorState(
                context,
                message: state.message,
                onRetry: storyListProvider.getAllStories,
              );
            }

            if (state is StoryListNoInternetState) {
              return _buildErrorState(
                context,
                message: state.message,
                onRetry: storyListProvider.getAllStories,
              );
            }

            if (state is StoryListLoadedState) {
              if (state.stories.isEmpty) {
                return Center(
                  child: Text(
                    AppLocalizations.of(context)!.noStories,
                    style: theme.textTheme.bodyLarge,
                  ),
                );
              }

              return RefreshIndicator.adaptive(
                onRefresh: () {
                  return context.read<StoryListProvider>().getAllStories();
                },
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.stories.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final story = state.stories[index];
                    final createdAt = DateTime.tryParse(story.createdAt);

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => widget.onStoryTap(story.id),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: CachedNetworkImage(
                                    cacheManager: CacheManager(
                                      Config(
                                        'story_cache',
                                        stalePeriod: const Duration(days: 7),
                                      ),
                                    ),
                                    progressIndicatorBuilder:
                                        (context, url, progress) {
                                          return Container(
                                            color: StoryColors.background.color,
                                            child: Center(
                                              child: CircularProgressIndicator(
                                                value: progress.progress,
                                              ),
                                            ),
                                          );
                                        },
                                    imageUrl: story.photoUrl,
                                    fit: BoxFit.cover,
                                    errorWidget: (context, url, error) {
                                      return Container(
                                        color: StoryColors.background.color,
                                        child: const Center(
                                          child: Icon(
                                            Icons.broken_image_outlined,
                                            size: 40,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                story.name,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                story.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                createdAt == null
                                    ? story.createdAt
                                    : '${AppLocalizations.of(context)!.postedOn} ${createdAt.toLocal()}',
                                style: theme.textTheme.labelMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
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
              appLocalization.errorLoadingStories,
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
