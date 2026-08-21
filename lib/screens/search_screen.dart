import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/music_controller.dart';
import '../song_tittle.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {

  final searchController =
  TextEditingController();

  String query = '';

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.find<MusicController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search Songs',
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding:
            const EdgeInsets.all(16),

            child: TextField(
              controller: searchController,

              onChanged: (value) {
                setState(() {
                  query = value.toLowerCase();
                });
              },

              decoration:
              InputDecoration(
                hintText:
                'Search songs...',

                prefixIcon:
                const Icon(
                  Icons.search,
                ),

                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                    16,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: Obx(() {
              final results =
              controller.songs.where(
                    (song) {
                  return song.title
                      .toLowerCase()
                      .contains(query) ||
                      song.artist
                          .toLowerCase()
                          .contains(query);
                },
              ).toList();

              return ListView.builder(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                ),

                itemCount:
                results.length,

                itemBuilder:
                    (context, index) {
                  final song =
                  results[index];

                  final originalIndex =
                  controller.songs
                      .indexOf(song);

                  return SongTile(
                    song: song,
                    index:
                    originalIndex,
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}