import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/house_provider.dart';
import 'screens/home/home_screen.dart';
import 'providers/room_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HouseProvider()),
        ChangeNotifierProvider(create: (_) => RoomProvider()),
      ],
      child: const AXSFinderApp(),
    ),
  );
}

class AXSFinderApp extends StatelessWidget {
  const AXSFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AXS Finder',
      //theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
