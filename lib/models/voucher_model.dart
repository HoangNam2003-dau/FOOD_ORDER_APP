class VoucherModel {
  final String code;
  final String title;
  final String description;
  final String savedAtIso;

  const VoucherModel({
    required this.code,
    required this.title,
    required this.description,
    required this.savedAtIso,
  });

  Map<String, dynamic> toJson() => {
        'code': code,
        'title': title,
        'description': description,
        'savedAtIso': savedAtIso,
      };

  factory VoucherModel.fromJson(Map<String, dynamic> json) {
    return VoucherModel(
      code: json['code'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      savedAtIso: json['savedAtIso'] as String? ?? DateTime.now().toIso8601String(),
    );
  }
}
