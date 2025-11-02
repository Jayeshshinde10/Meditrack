import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meditrack/routes/routes.dart';
import 'package:meditrack/screens/add_medicine.dart';
import 'package:meditrack/screens/home.dart';
import 'package:meditrack/screens/medicine_details.dart';
import 'package:meditrack/screens/splash_screen.dart';
import 'package:meditrack/widgets/app_bar.dart';

import '../screens/settings.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  routes: [
    GoRoute(
      path: Routes.initial,
      builder: (context, state) {
        return SplashScreen();
      },
    ),
    StatefulShellRoute.indexedStack(
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.addMedicine,
              builder: (context, state) => const AddMedicineScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
      builder: (context, state, navigationShell) {
        return Scaffold(
          appBar: CustomAppBar(
            title: navigationShell.currentIndex == 0
                ? "MediTrack"
                : navigationShell.currentIndex == 1
                ? "Add Medicines"
                : "Settings",
          ),
          body: navigationShell,
          bottomNavigationBar: BottomNavigationBar(
            onTap: (value) {
              navigationShell.goBranch(value);
            },
            currentIndex: navigationShell.currentIndex,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "settings",
              ),
            ],
          ),
        );
      },
    ),
    GoRoute(
      path: "${Routes.medicine}/:id",
      builder: (context, state) {
        final int? id = int.tryParse(state.pathParameters['id']!);
        return MedicineDatailsScreen(id: id ?? 0);
      },
    ),
  ],
);
