import 'package:game_hub/models/game_model.dart';

class ListGamesModel {
  final List<GameModel> listGamesModel;

  ListGamesModel(this.listGamesModel);

  ListGamesModel.fromJson(List<dynamic> json)
      : listGamesModel = json
      .map((item) => GameModel.fromJson(item))
      .toList();
}