class QuoteModel {
  final String quote;
  final String author;

  const QuoteModel({required this.quote, required this.author});
  factory QuoteModel.fromJson(json) {
    return QuoteModel(quote: json['quote'], author: json['author']);
  }
}
