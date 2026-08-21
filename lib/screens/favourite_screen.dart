import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/music_controller.dart';
import '../song_tittle.dart';


class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorites',
        ),
      ),

      body: Obx(() {
        final favorites =
        controller.songs
            .where(
              (song) =>
          song.isFavorite,
        )
            .toList();

        if (favorites.isEmpty) {
          return const Center(
            child: Text(
              'No favorite songs',
            ),
          );
        }

        return ListView.builder(
          padding:
          const EdgeInsets.all(16),

          itemCount: favorites.length,

          itemBuilder: (context, index) {
            final song =
            favorites[index];

            final originalIndex =
            controller.songs.indexOf(
              song,
            );

            return SongTile(
              song: song,
              index: originalIndex,
            );
          },
        );
      }),
    );
  }
}