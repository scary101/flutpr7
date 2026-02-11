import 'package:prac7/features/quotes/domain/entities/quote.dart';

class QuoteModel {
  const QuoteModel({
    required this.quote,
    required this.author,
    required this.category,
  });

  final String quote;
  final String author;
  final String category;

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      quote: (json['quote'] as String?) ?? '',
      author: (json['author'] as String?) ?? 'Unknown',
      category: (json['category'] as String?) ?? 'General',
    );
  }

  Quote toEntity() {
    return Quote(
      text: quote,
      author: author,
      category: category,
    );
  }
}
