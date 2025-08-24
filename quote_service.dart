import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  static const String _url = 'https://api.api-ninjas.com/v1/quotes';
  static const String _apiKey = 's8EynFQ/UTkZi0PBYLuE2g==EzMd5JgQriIboSr1';  // Apni API key yahan daalein

  static Future<List<Quote>> fetchQuotes() async {
    final response = await http.get(
      Uri.parse(_url),
      headers: {'X-Api-Key': _apiKey},
    );

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Quote.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load quotes');
    }
  }
}
