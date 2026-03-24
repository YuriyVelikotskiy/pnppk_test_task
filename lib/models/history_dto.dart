class HistoryDto {
  final String expression;
  final String answer;

  HistoryDto({required this.expression, required this.answer});

  Map<String, String> toJson() {
    return {
      'expression': expression,
      'answer': answer,
    };
  }

  factory HistoryDto.fromJson(Map<String, dynamic> json) {
    return HistoryDto(
      expression: json['expression'] as String,
      answer: json['answer'] as String,
    );
  }

  static List<HistoryDto> listFromJson(List<dynamic> jsonList) {
    return jsonList.map((item) => HistoryDto.fromJson(item as Map<String, dynamic>)).toList();
  }

  @override
  String toString() {
    return '$expression = $answer';
  }
}