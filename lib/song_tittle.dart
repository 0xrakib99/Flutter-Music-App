import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/music_controller.dart';
import '../models/song_model.dart';

class SongTile extends StatelessWidget {
  final SongModel song;
  final int index;

  const SongTile({
    super.key,
    required this.song,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();

    return Card(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),

      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),

        leading: Container(
          width: 55,
          height: 55,

          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(12),

            gradient:
            const LinearGradient(
              colors: [
                Colors.teal,
                Colors.deepPurple,
                Colors.purpleAccent,

              ],
            ),
          ),

          child: const Icon(
            Icons.music_note,
            color: Colors.white,
          ),
        ),

        title: Text(
          song.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          song.artist,
        ),

        trailing: IconButton(
          icon: Icon(
            song.isFavorite
                ? Icons.favorite
                : Icons.favorite_border,
          ),

          onPressed: () {
            controller.toggleFavorite(index);
          },
        ),

        onTap: () {
          controller.playSong(index);
        },
      ),
    );
  }
}