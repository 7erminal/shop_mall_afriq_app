// import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

SystemBloc systemBloc = SystemBloc();
ItemBloc itemBloc = ItemBloc();
CartBloc cartBloc = CartBloc();

/// Named routes used across the app.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String product = '/product';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
}
