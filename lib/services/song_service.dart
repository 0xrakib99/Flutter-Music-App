import 'package:just_audio/just_audio.dart';

import '../models/song_model.dart';

class MusicService {
  static final MusicService _instance = MusicService._internal();

  factory MusicService() => _instance;

  MusicService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();

  List<SongModel> _songs = [];

  int _currentSongIndex = -1;

  AudioPlayer get audioPlayer => _audioPlayer;

  List<SongModel> get songs => _songs;

  int get currentSongIndex => _currentSongIndex;

  void setSongs(List<SongModel> songs) {
    _songs = songs;
  }

  Future<void> playSong(int index) async {
    if (_songs.isEmpty) return;

    if (index < 0 || index >= _songs.length) return;

    _currentSongIndex = index;

    await _audioPlayer.setFilePath(
      _songs[index].path,
    );

    await _audioPlayer.play();
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> resume() async {
    await _audioPlayer.play();
  }

  Future<void> next() async {
    if (_songs.isEmpty) return;

    int nextIndex = _currentSongIndex + 1;

    if (nextIndex >= _songs.length) {
      nextIndex = 0;
    }

    await playSong(nextIndex);
  }

  Future<void> previous() async {
    if (_songs.isEmpty) return;

    int previousIndex = _currentSongIndex - 1;

    if (previousIndex < 0) {
      previousIndex = _songs.length - 1;
    }

    await playSong(previousIndex);
  }

  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  Future<void> dispose() async {
    await _audioPlayer.dispose();
  }
}
