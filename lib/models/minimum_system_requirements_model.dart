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
      : os = json['os'] ?? 'Não informado',
        processor = json['processor'] ?? 'Não informado',
        memory = json['memory'] ?? 'Não informado',
        graphics = json['graphics'] ?? 'Não informado',
        storage = json['storage'] ?? 'Não informado';
}