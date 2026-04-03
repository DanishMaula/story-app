enum AppFlavor { free, paid }

class FlavorConfig {
  static late FlavorConfig _instance;

  final AppFlavor flavor;
  final String appName;
  final bool canAddLocation;

  FlavorConfig({
    required this.flavor,
    required this.appName,
    required this.canAddLocation,
  });

  static void setInstance(FlavorConfig config) {
    _instance = config;
  }

  static FlavorConfig get instance => _instance;
}
