class MinimumSystemRequirementsModel {
  final String os;
  final String processor;
  final String memory;
  final String graphics;
  final String storage;

  MinimumSystemRequirementsModel(
    this.os,
    this.processor,
    this.memory,
    this.graphics,
    this.storage,
  );

  MinimumSystemRequirementsModel.fromJson(Map<String, dynamic> json)
    : os = json['os'],
      processor = json['processor'],
      memory = json['memory'],
      graphics = json['graphics'],
      storage = json['storage'];
}
