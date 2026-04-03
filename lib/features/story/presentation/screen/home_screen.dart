import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/config/localization/l10n/app_localizations.dart';
import 'package:story_app/features/story/presentation/provider/story_list_provider.dart';
import 'package:story_app/features/story/presentation/widgets/flag_icon_widget.dart';
import 'package:story_app/config/static/story_list_result_state.dart';
import 'package:story_app/config/style/colors/story_colors.dart';
import 'package:story_app/features/story/presentation/widgets/item_story.dart';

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

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  final Map<int, bool> _animatedIndices = {};

  @override
  void initState() {
    super.initState();
    final provider = context.read<StoryListProvider>();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    Future.microtask(() {
      provider.getAllStories();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<StoryListProvider>().loadMoreStories();
    }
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
                onRefresh: () async {
                  final provider = context.read<StoryListProvider>();
                  provider.resetPagination();
                  await provider.getAllStories();
                },
                child: ListView.separated(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount:
                      state.stories.length +
                      (storyListProvider.isLoadingMore ? 1 : 0),
                  separatorBuilder: (_, index) {
                    if (index == state.stories.length) {
                      return const SizedBox.shrink();
                    }
                    return const SizedBox(height: 12);
                  },
                  itemBuilder: (context, index) {
                    if (index == state.stories.length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: AnimatedOpacity(
                            opacity: 1.0,
                            duration: const Duration(milliseconds: 300),
                            child: CircularProgressIndicator(
                              color: StoryColors.primary.color,
                            ),
                          ),
                        ),
                      );
                    }

                    final story = state.stories[index];
                    final isAnimated = _animatedIndices[index] ?? false;

                    // Set animation flag on first build
                    if (!isAnimated) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted) {
                          setState(() {
                            _animatedIndices[index] = true;
                          });
                        }
                      });
                    }

                    return AnimatedOpacity(
                      opacity: isAnimated ? 1.0 : 0.0,
                      duration: Duration(milliseconds: 300 + (index * 100)),
                      child: AnimatedSlide(
                        offset: isAnimated ? Offset.zero : const Offset(0, 0.5),
                        duration: Duration(milliseconds: 300 + (index * 100)),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => widget.onStoryTap(story.id),
                          child: ItemStory(story: story),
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
