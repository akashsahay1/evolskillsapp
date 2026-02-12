class Vocab {
  final int id;
  final String word;
  final String definition;
  final String exampleSentence;

  Vocab({
    required this.id,
    required this.word,
    required this.definition,
    required this.exampleSentence,
  });

  factory Vocab.fromJson(Map<String, dynamic> json) {
    return Vocab(
      id: json['id'],
      word: json['word'] ?? '',
      definition: json['definition'] ?? '',
      exampleSentence: json['example_sentence'] ?? '',
    );
  }

  void operator [](String other) {}
}
