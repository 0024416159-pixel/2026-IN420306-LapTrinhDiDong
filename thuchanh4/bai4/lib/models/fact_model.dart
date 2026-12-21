class FactModel {
  final String fact;
  final int length;

  const FactModel({
    required this.fact,
    required this.length,
  });

  factory FactModel.fromJson(Map<String, dynamic> json) {
    return FactModel(
      fact: (json['fact'] ?? '').toString(),
      length: (json['length'] is int)
          ? json['length'] as int
          : int.tryParse(json['length']?.toString() ?? '0') ?? 0,
    );
  }
}
