sealed class PageConfiguration {}

final class SplashPageConfig extends PageConfiguration {}

final class LoginPageConfig extends PageConfiguration {}

final class RegisterPageConfig extends PageConfiguration {}

final class HomePageConfig extends PageConfiguration {}

final class DetailPageConfig extends PageConfiguration {
  final String storyId;

  DetailPageConfig(this.storyId);
}

final class AddStoryPageConfig extends PageConfiguration {}

final class MapPageConfig extends PageConfiguration {}

final class ImageSourceDialogPageConfig extends PageConfiguration {}

final class UnknownPageConfig extends PageConfiguration {}
