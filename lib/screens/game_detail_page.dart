import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web/web.dart' as web;
import 'package:game_hub/controllers/game_controller.dart';
import 'package:game_hub/models/game_model.dart';

class GameDetailPage extends StatefulWidget {
  const GameDetailPage({super.key, required this.gameId});
  final int gameId;

  @override
  State<GameDetailPage> createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage> {
  var controller = GameController.listGames;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.listDetailGameAsync(widget.gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes do Jogo')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final detail = controller.gameDetailObs.value;
        if (detail == null) {
          return const Center(child: Text('Não foi possível carregar o jogo.'));
        }
        final req = detail.minimumSystemRequirements;
        final isFav = controller.favoritos.any((j) => j.id == detail.id);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(detail.thumbnail, width: double.infinity, fit: BoxFit.cover),
              const SizedBox(height: 12),
              Text(detail.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text('${detail.genre} • ${detail.platform}'),
              const SizedBox(height: 12),
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      if (isFav) {
                        controller.favoritos.removeWhere((j) => j.id == detail.id);
                      } else {
                        controller.favoritos.add(GameModel(
                          detail.id, detail.title, detail.thumbnail, detail.shortDescription,
                          detail.gameUrl, detail.genre, detail.platform, detail.publisher,
                          detail.developer, detail.releaseDate, detail.freetogameProfileUrl,
                        ));
                      }
                    },
                    icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                    label: Text(isFav ? 'Remover Favorito' : 'Favoritar'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () => web.window.open(detail.gameUrl, '_blank'),
                    child: const Text('Acessar Jogo'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(detail.description),
              if (detail.screenshots.listScreenshotsModel.isNotEmpty) ...[
                const Divider(height: 24),
                const Text('Capturas de Tela:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: detail.screenshots.listScreenshotsModel.length,
                    itemBuilder: (context, index) {
                      final shot = detail.screenshots.listScreenshotsModel[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(shot.image, width: 240, fit: BoxFit.cover),
                        ),
                      );
                    },
                  ),
                ),
              ],
              const Divider(height: 24),
              Text('Desenvolvedora: ${detail.developer}'),
              Text('Publicadora: ${detail.publisher}'),
              Text('Lançamento: ${detail.releaseDate}'),
              if (req != null) ...[
                const Divider(height: 24),
                const Text('Requisitos Mínimos:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('SO: ${req.os}'),
                Text('Processador: ${req.processor}'),
                Text('Memória: ${req.memory}'),
                Text('Gráficos: ${req.graphics}'),
                Text('Armazenamento: ${req.storage}'),
              ],
            ],
          ),
        );
      }),
    );
  }
}