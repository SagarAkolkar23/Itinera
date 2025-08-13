import 'package:flutter/material.dart';
import 'package:itinera/core/router/AppRoutes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Itinera", 
      debugShowCheckedModeBanner: false,
      routerConfig: AppRoutes.router);
  }
}
