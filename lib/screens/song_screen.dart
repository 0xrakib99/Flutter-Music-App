import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/music_controller.dart';
import '../song_tittle.dart';


class SongsScreen extends StatelessWidget {
  const SongsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Songs'),
      ),

      body: Obx(
            () => ListView.builder(
          padding: const EdgeInsets.all(16),

          itemCount:
          controller.songs.length,

          itemBuilder: (context, index) {
            return SongTile(
              song: controller.songs[index],
              index: index,
            );
          },
        ),
      ),
    );
  }
}