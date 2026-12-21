class Fact {
  final String fact;

  Fact({required this.fact});

  factory Fact.fromJson(Map<String, dynamic> json) {
    final value = json['fact'];
    if (value is! String || value.trim().isEmpty) {
      throw const FormatException('Thiếu nội dung fact');
    }
    return Fact(fact: value.trim());
  }
}
