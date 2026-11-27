import 'package:flutter/material.dart';
import 'package:game_hub/controllers/game_controller.dart';
import 'package:get/get.dart';
import 'package:game_hub/screens/game_detail_page.dart';
import 'package:game_hub/components/game_card.dart';

class GameListPage extends StatefulWidget {
  const GameListPage({super.key, required this.title});

  final String title;

  @override
  State<GameListPage> createState() => _GameListPageState();
}

class _GameListPageState extends State<GameListPage> {
  var controller = GameController.listGames;

  @override
  void initState() {
    super.initState();
    controller.listGamesAsync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Obx(() => controller.isLoading.value
            ? Center(
          child: CircularProgressIndicator(),
        )
            : Container(
          child: ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: controller.listGamesObs.length,
              itemBuilder: (BuildContext context, int index) {
                return Card(
                  child: ListTile(
                    onTap: () {
                      Get.to(GameDetailPage(
                          gameModel:
                          controller.listGamesObs[index]));
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: GameCard(
                          image:
                          'assets/imagens_moedas/${"controller.listGamesObs[index].symbol"}.png',
                          width: 50),
                    ),
                    trailing: Icon(Icons.chevron_right),
                  ),
                );
              }),
        )));
  }
}