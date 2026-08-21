import 'package:get/get.dart';

import '../models/song_model.dart';

import '../services/song_service.dart';

class MusicController extends GetxController {

  final MusicService musicService = MusicService();

  final songs = <SongModel>[].obs;

  final currentIndex = (-1).obs;

  final isPlaying = false.obs;

  final position = Duration.zero.obs;

  final duration = Duration.zero.obs;

  @override
  void onInit() {
    super.onInit();

    loadSongs();

    musicService.audioPlayer.playerStateStream.listen(
          (state) {
        isPlaying.value = state.playing;
      },
    );

    musicService.audioPlayer.positionStream.listen(
          (value) {
        position.value = value;
      },
    );

    musicService.audioPlayer.durationStream.listen(
          (value) {
        duration.value = value ?? Duration.zero;
      },
    );
  }

  void loadSongs() {
    songs.value = [
      SongModel(
        id: '1',
        title: 'Amon Jodi Hoto',
        artist: 'Music',
        album: 'Dream Album',
        path: '/storage/emulated/0/Music/amon jodi hoto.mp3',
        artwork: '',
      ),

      SongModel(
        id: '2',
        title: 'Nobir Prem',
        artist: 'Gojol',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/Nobir Prem.mp3',
        artwork: '',
      ),

      SongModel(
        id: '3',
        title: 'Achi Go Dubaa',
        artist: 'Gojol',
        album: 'Ocean Album',
        path: '/storage/emulated/0/Music/Achi go duba.mp3',
        artwork: '',
      ),
    SongModel(
    id: '4',
    title: 'Ajmir Mahmud All',
    artist: 'Gojol list',
    album: 'Night Album',
    path: '/storage/emulated/0/Music/ajmir.mp3',
    artwork: '',),
      SongModel(
        id: '5',
        title: 'Baba',
        artist: 'Gojol',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/Baba.mp3',
        artwork: '',),
      SongModel(
        id: '6',
        title: 'Doyal Nobi',
        artist: 'Gojol',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/Doyal Nobi.mp3',
        artwork: '',),
      SongModel(
        id: '7',
        title: 'Ki Jala',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/Ki Jala.mp3',
        artwork: '',),
      SongModel(
        id: '8',
        title: 'Mon maji',
        artist: 'Gojol',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/Mon maji.mp3',
        artwork: '',),
      SongModel(
        id: '9',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
      SongModel(
        id: '10',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
      SongModel(
        id: '11',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
      SongModel(
        id: '12',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
      SongModel(
        id: '13',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
      SongModel(
        id: '14',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
      SongModel(
        id: '15',
        title: 'RAKIB',
        artist: 'Music',
        album: 'Night Album',
        path: '/storage/emulated/0/Music/RAKIB.mp3',
        artwork: '',),
    ];

    musicService.setSongs(songs);
  }

  Future<void> playSong(int index) async {
    currentIndex.value = index;

    await musicService.playSong(index);
  }

  Future<void> togglePlayPause() async {
    if (isPlaying.value) {
      await musicService.pause();
    } else {
      await musicService.resume();
    }
  }

  Future<void> nextSong() async {
    await musicService.next();

    currentIndex.value =
        musicService.currentSongIndex;
  }

  Future<void> previousSong() async {
    await musicService.previous();

    currentIndex.value =
        musicService.currentSongIndex;
  }

  Future<void> seek(Duration value) async {
    await musicService.seek(value);
  }

  void toggleFavorite(int index) {
    songs[index].isFavorite =
    !songs[index].isFavorite;

    songs.refresh();
  }
}
