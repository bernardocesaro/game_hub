import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web/web.dart' as web;
import 'package:game_hub/controllers/game_controller.dart';
import 'package:game_hub/models/game_model.dart';
import 'package:game_hub/screens/game_detail_page.dart';
import 'package:game_hub/screens/favorite_page.dart';
import 'package:game_hub/components/game_card.dart';

class GameListPage extends StatefulWidget {
  const GameListPage({super.key, required this.title});
  final String title;

  @override
  State<GameListPage> createState() => _GameListPageState();
}

class _GameListPageState extends State<GameListPage> {
  var controller = GameController.listGames;
  var buscaCtrl = TextEditingController();

  // Estado local da tela: apenas 1 filtro ativo por vez
  String tipoFiltro = 'todos'; // 'todos', 'busca', 'plataforma', 'categoria', 'ordem'
  String valorFiltro = '';

  @override
  void initState() {
    super.initState();
    controller.listGamesAsync();
  }

  void _aplicarFiltro(String tipo, String valor) {
    setState(() {
      tipoFiltro = tipo;
      valorFiltro = valor;
      if (tipo != 'busca') buscaCtrl.clear();
    });
  }

  List<GameModel> _obterJogosFiltrados() {
    final lista = List<GameModel>.from(controller.listGamesObs);

    if (tipoFiltro == 'busca' && valorFiltro.isNotEmpty) {
      return lista.where((j) => j.title.toLowerCase().contains(valorFiltro.toLowerCase())).toList();
    }
    if (tipoFiltro == 'plataforma') {
      return lista.where((j) => j.platform.toLowerCase().contains(valorFiltro.toLowerCase())).toList();
    }
    if (tipoFiltro == 'categoria') {
      return lista.where((j) => j.genre.toLowerCase() == valorFiltro.toLowerCase()).toList();
    }
    if (tipoFiltro == 'ordem' && valorFiltro == 'alphabetical') {
      lista.sort((a, b) => a.title.compareTo(b.title));
    }
    if (tipoFiltro == 'ordem' && valorFiltro == 'release-date') {
      lista.sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
    }
    return lista;
  }

  void _abrirFiltros() {
    Get.bottomSheet(
      Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Plataforma', style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Todos'),
                  selected: tipoFiltro == 'todos',
                  onSelected: (_) { _aplicarFiltro('todos', ''); Get.back(); },
                ),
                ChoiceChip(
                  label: const Text('PC (Windows)'),
                  selected: tipoFiltro == 'plataforma' && valorFiltro == 'pc',
                  onSelected: (_) { _aplicarFiltro('plataforma', 'pc'); Get.back(); },
                ),
                ChoiceChip(
                  label: const Text('Navegador'),
                  selected: tipoFiltro == 'plataforma' && valorFiltro == 'browser',
                  onSelected: (_) { _aplicarFiltro('plataforma', 'browser'); Get.back(); },
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Categoria', style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: ['Shooter', 'MMORPG', 'Strategy', 'Racing', 'Fighting'].map((cat) => ChoiceChip(
                label: Text(cat),
                selected: tipoFiltro == 'categoria' && valorFiltro == cat,
                onSelected: (_) { _aplicarFiltro('categoria', cat); Get.back(); },
              )).toList(),
            ),
            const SizedBox(height: 8),
            const Text('Ordenação', style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Ordem Alfabética'),
                  selected: tipoFiltro == 'ordem' && valorFiltro == 'alphabetical',
                  onSelected: (_) { _aplicarFiltro('ordem', 'alphabetical'); Get.back(); },
                ),
                ChoiceChip(
                  label: const Text('Mais Recentes'),
                  selected: tipoFiltro == 'ordem' && valorFiltro == 'release-date',
                  onSelected: (_) { _aplicarFiltro('ordem', 'release-date'); Get.back(); },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: controller.listGamesAsync),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: _abrirFiltros),
          IconButton(icon: const Icon(Icons.favorite), onPressed: () => Get.to(() => const FavoritePage())),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: buscaCtrl,
              onChanged: (texto) => _aplicarFiltro(texto.isEmpty ? 'todos' : 'busca', texto),
              decoration: InputDecoration(
                hintText: 'Buscar jogo...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _aplicarFiltro('todos', ''),
                ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              final jogos = _obterJogosFiltrados();
              if (jogos.isEmpty) {
                return const Center(child: Text('Nenhum jogo encontrado.'));
              }
              return GridView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: jogos.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 250,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final game = jogos[index];
                  return GameCard(
                    game: game,
                    onTap: () => Get.to(() => GameDetailPage(gameId: game.id)),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}