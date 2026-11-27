import 'package:game_hub/models/game_model.dart';

class ListGamesModel {
  final List<GameModel> listGamesModel;

  ListGamesModel(this.listGamesModel);

  ListGamesModel.fromJson(Map<String, dynamic> json)
    : listGamesModel = List.from(json.values)
          .map((item) => GameModel.fromJson(item))
          .toList();
}
