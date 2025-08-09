import '../models/route_model.dart';
import 'package:flutter/material.dart';

class RoutesData {
  static const List<RouteModel> routes = [
    RouteModel(
      title: 'Animación Básica',
      description: 'Ejemplo de animación básica con Rive',
      route: '/basic-animation',
      icon: Icons.animation,
    ),
  ];
}
