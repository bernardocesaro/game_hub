import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:game_hub/models/list_game_model.dart';

class GameService {
  String url = "https://www.freetogame.com/api";

  Future<ListGamesModel> fetchListGamesModel() async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      Map<String, dynamic> retorno = jsonDecode(response.body);
      return ListGamesModel.fromJson(retorno);
    } else {
      throw Exception('Falhou ao Carregar!!!');
    }
  }
}
