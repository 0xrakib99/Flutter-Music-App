import 'package:flutter/material.dart';
import 'package:music_player_app/screens/song_screen.dart';

import 'favourite_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() =>
      _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final pages = const [
    HomeScreen(),
    SongsScreen(),
    FavoriteScreen(),
    SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar:
      NavigationBar(
        selectedIndex: currentIndex,

        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon:
            Icon(Icons.home),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.music_note_outlined),
            selectedIcon:
            Icon(Icons.music_note),
            label: 'Songs',
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite_border,
            ),
            selectedIcon:
            Icon(Icons.favorite,color: Colors.red,),
            label: 'Favorites',
          ),

          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
        ],
      ),
    );
  }
}