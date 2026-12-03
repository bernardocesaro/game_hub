import 'package:get/get.dart';
import 'package:game_hub/services/game_service.dart';
import 'package:game_hub/models/game_model.dart';
import 'package:game_hub/models/game_detail_model.dart';

class GameController extends GetxController {
  GameService gameService = GameService();

  var isLoading = false.obs;
  var listGamesObs = <GameModel>[].obs;
  var gameDetailObs = Rxn<GameDetailModel>();
  var favoritos = <GameModel>[].obs;

  static GameController get listGames => Get.find();

  Future<void> listGamesAsync() async {
    isLoading.value = true;
    var list = await gameService.fetchListGamesModel();
    listGamesObs.value = list.listGamesModel;
    isLoading.value = false;
  }

  Future<void> listDetailGameAsync(int id) async {
    isLoading.value = true;
    gameDetailObs.value = await gameService.fetchGameDetail(id);
    isLoading.value = false;
  }
}