class SongModel {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String path;
  final String artwork;

  bool isFavorite;

  SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.path,
    required this.artwork,
    this.isFavorite = false,
  });
}