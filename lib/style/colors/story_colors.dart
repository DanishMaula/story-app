import 'package:flutter/material.dart';

enum StoryColors {
  primary("Ocean Blue", Color(0xFF0B4F8A)),
  secondary("Sky Cyan", Color(0xFF1F9FB8)),
  accent("Fresh Mint", Color(0xFF5CC8A1)),
  background("Mist White", Color(0xFFF4F8FB)),
  surface("White", Colors.white),
  textPrimary("Slate 900", Color(0xFF1E293B)),
  textSecondary("Slate 500", Color(0xFF64748B)),
  success("Emerald", Color(0xFF1E9E73)),
  error("Crimson", Color(0xFFBE123C));

  const StoryColors(this.name, this.color);
  final String name;
  final Color color;
}
