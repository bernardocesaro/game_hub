class ScreenshotModel {
  final int id;
  final String image;

  ScreenshotModel(this.id, this.image);

  ScreenshotModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] ?? 0,
        image = json['image'] ?? '';
}