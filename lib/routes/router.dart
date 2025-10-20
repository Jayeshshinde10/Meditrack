import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meditrack/routes/routes.dart';
import 'package:meditrack/screens/home.dart';
import 'package:meditrack/screens/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: Routes.initial,
      builder: (context, state) {
        return SplashScreen();
      },
    ),
    GoRoute(
      path: Routes.home,
      builder: (context, state) {
        return HomeScreen();
      },
    ),
  ],
);
