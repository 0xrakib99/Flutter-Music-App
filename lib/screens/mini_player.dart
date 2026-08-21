import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/music_controller.dart';
import '../screens/player_screen.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();

    return Obx(() {
      if (controller.currentIndex.value == -1) {
        return const SizedBox();
      }

      final song = controller.songs[
      controller.currentIndex.value
      ];

      return GestureDetector(
        onTap: () {
          Get.to(
                () => const PlayerScreen(),
          );
        },

        child: Container(
          margin: const EdgeInsets.all(10),

          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: Colors.deepPurple.shade900,
            borderRadius:
            BorderRadius.circular(16),
          ),

          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(10),

                  color: Colors.deepPurple,
                ),

                child: const Icon(
                  Icons.music_note,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    Text(
                      song.title,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(
                      song.artist,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: controller
                    .previousSong,

                icon: const Icon(
                  Icons.skip_previous,
                ),
              ),

              IconButton(
                onPressed: controller
                    .togglePlayPause,

                icon: Icon(
                  controller.isPlaying.value
                      ? Icons.pause_circle
                      : Icons.play_circle,
                ),
              ),

              IconButton(
                onPressed:
                controller.nextSong,

                icon: const Icon(
                  Icons.skip_next,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}