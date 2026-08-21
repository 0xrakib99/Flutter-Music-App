import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/music_controller.dart';
import '../song_tittle.dart';
import 'mini_player.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Music Player',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.settings_outlined,
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: Obx(
                  () {
                return ListView.builder(
                  padding:
                  const EdgeInsets.all(16),

                  itemCount:
                  controller.songs.length,

                  itemBuilder:
                      (context, index) {
                    return SongTile(
                      song:
                      controller.songs[index],

                      index: index,
                    );
                  },
                );
              },
            ),
          ),

           MiniPlayer(),
        ],
      ),
    );
  }
}