import 'package:flutter/material.dart';
import 'package:story_app/config/flavor/flavor_config.dart';
import 'package:story_app/main.dart' show MainApp;

void main() {
  FlavorConfig.setInstance(
    FlavorConfig(
      flavor: AppFlavor.paid,
      appName: 'Story App Pro',
      canAddLocation: true,
    ),
  );
  runApp(MainApp());
}
