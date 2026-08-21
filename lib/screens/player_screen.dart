import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/music_controller.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  String formatDuration(Duration duration) {
    String twoDigits(int n) =>
        n.toString().padLeft(2, '0');

    final minutes =
    twoDigits(duration.inMinutes.remainder(60));

    final seconds =
    twoDigits(duration.inSeconds.remainder(60));

    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Now Playing',
        ),

        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.currentIndex.value ==
            -1) {
          return const Center(
            child: Text(
              'No song selected',
            ),
          );
        }

        final song = controller.songs[
        controller.currentIndex.value];

        final duration =
            controller.duration.value;

        final position =
            controller.position.value;

        return Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [
              const Spacer(),

              Container(
                width: 280,
                height: 280,

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(30),

                  gradient:
                  const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                    colors: [
                      Colors.deepPurple,
                      Colors.purpleAccent,
                    ],
                  ),

                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),

                child: const Icon(
                  Icons.music_note,
                  size: 100,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 35),

              Text(
                song.title,

                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                song.artist,

                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade400,
                ),
              ),

              const SizedBox(height: 30),

              Slider(
                value: position.inSeconds
                    .toDouble()
                    .clamp(
                  0,
                  duration.inSeconds
                      .toDouble(),
                ),

                max: duration.inSeconds
                    .toDouble()
                    .clamp(1, double.infinity),

                onChanged: (value) {
                  controller.seek(
                    Duration(
                      seconds: value.toInt(),
                    ),
                  );
                },
              ),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    formatDuration(position),
                  ),

                  Text(
                    formatDuration(duration),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,

                children: [
                  IconButton(
                    onPressed:
                    controller.previousSong,

                    icon: const Icon(
                      Icons.skip_previous,
                    ),

                    iconSize: 45,
                  ),

                  Obx(
                        () => IconButton(
                      onPressed: controller
                          .togglePlayPause,

                      icon: Icon(
                        controller.isPlaying
                            .value
                            ? Icons.pause_circle
                            : Icons.play_circle,
                      ),

                      iconSize: 75,
                    ),
                  ),

                  IconButton(
                    onPressed:
                    controller.nextSong,

                    icon: const Icon(
                      Icons.skip_next,
                    ),

                    iconSize: 45,
                  ),
                ],
              ),

              const Spacer(),
            ],
          ),
        );
      }),
    );
  }
}