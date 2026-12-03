import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:game_hub/controllers/game_controller.dart';
import 'package:game_hub/components/game_card.dart';
import 'package:game_hub/screens/game_detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = GameController.listGames;

    return Scaffold(
      appBar: AppBar(title: const Text('Meus Favoritos')),
      body: Obx(() {
        if (controller.favoritos.isEmpty) {
          return const Center(child: Text('Nenhum jogo favoritado ainda.'));
        }
        return GridView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: controller.favoritos.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 250,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            final game = controller.favoritos[index];
            return GameCard(
              game: game,
              onTap: () => Get.to(() => GameDetailPage(gameId: game.id)),
            );
          },
        );
      }),
    );
  }
}