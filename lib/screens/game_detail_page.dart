import 'package:flutter/material.dart';
import 'package:game_hub/models/game_model.dart';
import 'package:game_hub/components/game_card.dart';

class GameDetailPage extends StatefulWidget {
  GameDetailPage({super.key, required this.gameModel});

  final GameModel gameModel;

  @override
  _GameDetailPageState createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalhes")),
      body: Container(
        child: Column(
          children: [
            GameCard(
              image: "assets/imagens_moedas/${"widget.gameModel.symbol"}.png",
              width: 50,
            ),
            SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: Text("Compra"),
                    leading: Text("widget.gameModel.symbol"),
                  ),
                  ListTile(
                    title: Text("Venda"),
                    leading: Text("widget.cotacaoModel.symbol"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
