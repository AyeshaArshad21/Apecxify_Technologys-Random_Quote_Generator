class Quote{
  final String text;
  final String author;

  Quote({
    required this.text,
    required this.author,
  });

  // factory method
  factory Quote.fromJson(Map<String, dynamic> json){
    return Quote(
      text: json['quote'] ?? 'No quote available',
      author: json['author'] ?? 'Unknown',
    );
  }
}