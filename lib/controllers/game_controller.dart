import 'package:get/get.dart';
import 'package:game_hub/services/game_service.dart';
import 'package:game_hub/models/game_model.dart';

class GameController extends GetxController {
  GameService gameService = GameService();

  var isLoading = false.obs;

  var listGamesObs = <GameModel>[].obs;

  static GameController get listGames => Get.find();

  Future<dynamic> listGamesAsync() async {
    isLoading.value = true;
    var list = await gameService.fetchListGamesModel();
    listGamesObs.value = list.listGamesModel;
    isLoading.value = false;
    return listGamesObs;
  }
}
