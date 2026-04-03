import 'package:flutter/material.dart';
import 'package:story_app/config/style/colors/story_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              StoryColors.primary.color.withValues(alpha: 0.15),
              StoryColors.accent.color.withValues(alpha: 0.12),
              theme.scaffoldBackgroundColor,
            ],
            stops: const [0, 0.45, 1],
          ),
        ),
        child: Center(
          child: Text(
            'Story App',
            style: theme.textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
