import 'package:game_hub/models/screenshot_model.dart';

class ListScreenshotsModel {
  final List<ScreenshotModel> listScreenshotsModel;

  ListScreenshotsModel(this.listScreenshotsModel);

  ListScreenshotsModel.fromJson(Map<String, dynamic> json)
    : listScreenshotsModel = List.from(json.values)
          .map((item) => ScreenshotModel.fromJson(item))
          .toList();
}
