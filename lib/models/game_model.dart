class GameModel {
  final int id;
  final String title;
  final String thumbnail;
  final String shortDescription;
  final String gameUrl;
  final String genre;
  final String platform;
  final String publisher;
  final String developer;
  final String releaseDate;
  final String freetogameProfileUrl;

  GameModel(
      this.id,
      this.title,
      this.thumbnail,
      this.shortDescription,
      this.gameUrl,
      this.genre,
      this.platform,
      this.publisher,
      this.developer,
      this.releaseDate,
      this.freetogameProfileUrl,
      );

  GameModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] ?? 0,
        title = json['title'] ?? '',
        thumbnail = json['thumbnail'] ?? '',
        shortDescription = json['short_description'] ?? '',
        gameUrl = json['game_url'] ?? '',
        genre = json['genre'] ?? '',
        platform = json['platform'] ?? '',
        publisher = json['publisher'] ?? '',
        developer = json['developer'] ?? '',
        releaseDate = json['release_date'] ?? '',
        freetogameProfileUrl = json['freetogame_profile_url'] ?? '';
}