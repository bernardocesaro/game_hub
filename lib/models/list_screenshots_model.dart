import 'package:game_hub/models/screenshot_model.dart';

class ListScreenshotsModel {
  final List<ScreenshotModel> listScreenshotsModel;

  ListScreenshotsModel(this.listScreenshotsModel);

  ListScreenshotsModel.fromJson(List<dynamic>? json)
      : listScreenshotsModel = json == null
      ? []
      : json.map((item) => ScreenshotModel.fromJson(item)).toList();
}