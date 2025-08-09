import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/basic_animation_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String basicAnimation = '/basic-animation';
  
  static final Map<String, WidgetBuilder> _pageRegistry = {
    home: (context) => const HomePage(),
    basicAnimation: (context) => const BasicAnimationPage(),
  };
  
  static Map<String, WidgetBuilder> getRoutes() {
    return _pageRegistry;
  }
  
  static bool hasRoute(String route) {
    return _pageRegistry.containsKey(route);
  }
  
  static List<String> getAvailableRoutes() {
    return _pageRegistry.keys.toList();
  }
}
