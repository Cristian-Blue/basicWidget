import 'package:flutter/material.dart';

class AppPage {
  final String path;
  final String title;
  final String description;
  final IconData icon;
  final WidgetBuilder builder;

  const AppPage({
    required this.path,
    required this.title,
    required this.description,
    required this.icon,
    required this.builder,
  });
}