import 'package:game_hub/models/minimum_system_requirements_model.dart';
import 'package:game_hub/models/list_screenshots_model.dart';

class GameDetailModel {
  final int id;
  final String title;
  final String thumbnail;
  final String status;
  final String shortDescription;
  final String description;
  final String gameUrl;
  final String genre;
  final String platform;
  final String publisher;
  final String developer;
  final String releaseDate;
  final String freetogameProfileUrl;
  final MinimumSystemRequirementsModel? minimumSystemRequirements;
  final ListScreenshotsModel screenshots;

  GameDetailModel(
      this.id,
      this.title,
      this.thumbnail,
      this.status,
      this.shortDescription,
      this.description,
      this.gameUrl,
      this.genre,
      this.platform,
      this.publisher,
      this.developer,
      this.releaseDate,
      this.freetogameProfileUrl,
      this.minimumSystemRequirements,
      this.screenshots,
      );

  GameDetailModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] ?? 0,
        title = json['title'] ?? '',
        thumbnail = json['thumbnail'] ?? '',
        status = json['status'] ?? '',
        shortDescription = json['short_description'] ?? '',
        description = json['description'] ?? '',
        gameUrl = json['game_url'] ?? '',
        genre = json['genre'] ?? '',
        platform = json['platform'] ?? '',
        publisher = json['publisher'] ?? '',
        developer = json['developer'] ?? '',
        releaseDate = json['release_date'] ?? '',
        freetogameProfileUrl = json['freetogame_profile_url'] ?? '',
        minimumSystemRequirements = json['minimum_system_requirements'] != null
            ? MinimumSystemRequirementsModel.fromJson(json['minimum_system_requirements'])
            : null,
        screenshots = ListScreenshotsModel.fromJson(json['screenshots']);
}