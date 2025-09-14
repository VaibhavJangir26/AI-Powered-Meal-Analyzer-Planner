// class HistoryModel {
//   final int id;
//   final String prompt;
//   final DateTime? createdAt;
//   final String? response;
//
//   HistoryModel({
//     required this.id,
//     required this.prompt,
//     this.createdAt,
//     this.response,
//   });
//
//   factory HistoryModel.fromJson(Map<String, dynamic> json) {
//     return HistoryModel(
//       id: json['id'],
//       prompt: json['prompt'],
//       createdAt: DateTime.tryParse(json['createdAt']),
//       response: json['response'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id == 0 ? null : id, // let SQLite autoincrement
//       'prompt': prompt,
//       'createdAt': createdAt?.toIso8601String(),
//       'response': response,
//     };
//   }
// }

class HistoryModel {
  final int id;
  final String prompt;
  final String? response;
  final String? images; // paths as comma-separated string
  final DateTime? createdAt;

  HistoryModel({
    required this.id,
    required this.prompt,
    this.response,
    this.images,
    this.createdAt,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json['id'] ?? 0,
      prompt: json['prompt'],
      response: json['response'],
      images: json['images'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? ""),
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
}
