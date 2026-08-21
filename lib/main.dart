import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/music_controller.dart';
import 'screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(MusicController());

  runApp(
    const MusicApp(),
  );
}

class MusicApp extends StatelessWidget {
  const MusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Music Player',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),

        scaffoldBackgroundColor:
        const Color(0xff0D0D12),
      ),

      home: const MainScreen(),
    );
  }
}

