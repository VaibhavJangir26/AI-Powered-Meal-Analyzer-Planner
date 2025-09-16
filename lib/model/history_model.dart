class HistoryModel {
  final int id;
  final String prompt;
  final String? response;
  final String? images;
  final DateTime? createdAt;

  HistoryModel({
    required this.id,
    required this.prompt,
    this.response,
    this.images,
    this.createdAt,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    final idValue = json['id'];
    final parsedId = idValue is int
        ? idValue
        : (idValue != null ? int.tryParse(idValue.toString()) ?? 0 : 0);

    final createdAtRaw = json['createdAt'];
    final parsedCreatedAt = (createdAtRaw == null || createdAtRaw == '')
        ? null
        : DateTime.tryParse(createdAtRaw.toString());

    return HistoryModel(
      id: parsedId,
      prompt: json['prompt']?.toString() ?? '',
      response: json['response']?.toString(),
      images: json['images']?.toString(),
      createdAt: parsedCreatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id == 0 ? null : id,
      'prompt': prompt,
      'response': response,
      'images': images,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  HistoryModel copyWith({
    int? id,
    String? prompt,
    String? response,
    String? images,
    DateTime? createdAt,
  }) {
    return HistoryModel(
      id: id ?? this.id,
      prompt: prompt ?? this.prompt,
      response: response ?? this.response,
      images: images ?? this.images,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  List<String> get imageList {
    if (images == null) return [];
    return images!
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HistoryModel &&
        prompt == other.prompt &&
        (response ?? '') == (other.response ?? '') &&
        (images ?? '') == (other.images ?? '');
  }

  @override
  int get hashCode =>
      prompt.hashCode ^ (response ?? '').hashCode ^ (images ?? '').hashCode;

  @override
  String toString() {
    return 'HistoryModel(id: $id, prompt: $prompt, response: ${response?.substring(0, (response?.length ?? 0).clamp(0, 40))}, images: $images, createdAt: $createdAt)';
  }
}
