import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:game_hub/models/list_game_model.dart';
import 'package:game_hub/models/game_detail_model.dart';

class GameService {
  final String _baseUrl = "https://www.freetogame.com/api";

  Future<ListGamesModel> fetchListGamesModel() async {
    final response = await http.get(Uri.parse('$_baseUrl/games'));

    if (response.statusCode == 200) {
      List<dynamic> retorno = jsonDecode(response.body);
      return ListGamesModel.fromJson(retorno);
    } else {
      throw Exception('Falhou ao carregar os jogos!');
    }
  }

  Future<GameDetailModel> fetchGameDetail(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/game?id=$id'));

    if (response.statusCode == 200) {
      Map<String, dynamic> retorno = jsonDecode(response.body);
      return GameDetailModel.fromJson(retorno);
    } else {
      throw Exception('Falhou ao carregar os detalhes!');
    }
  }
}