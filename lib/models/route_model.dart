import 'package:flutter/material.dart';

class RouteModel {
  final String title;
  final String description;
  final String route;
  final IconData icon;

  const RouteModel({
    required this.title,
    required this.description,
    required this.route,
    required this.icon,
  });
}
