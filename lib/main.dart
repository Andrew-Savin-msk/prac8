import 'package:flutter/material.dart';
import 'features/goals/services/goal_service.dart';
import 'features/goals/services/goals_scope.dart';
import 'features/goals/app_router.dart';

void main() {
  runApp(
    GoalsScope(
      service: GoalService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = buildRouter(); // без параметров
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Goals',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      routerConfig: router,
    );
  }
}
