import 'package:get/get.dart';
import 'package:game_hub/controllers/game_controller.dart';

class ControllerBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GameController>(() => GameController());
  }
}
