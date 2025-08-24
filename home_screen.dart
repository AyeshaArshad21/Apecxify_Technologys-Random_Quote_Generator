import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quote_generator/widegts/quote_card.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Quote> _quotes = [];
  Quote? _currentQuote;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuotes();
  }

  // Fetch quotes from API
  Future<void> _loadQuotes() async {
    try {
      final quotes = await QuoteService.fetchQuotes();

      // If only 1 quote returned, add mock quotes for testing
      if (quotes.length == 1) {
        quotes.addAll([
          Quote(text: "Be yourself; everyone else is already taken.", author: "Oscar Wilde"),
          Quote(text: "In the middle of difficulty lies opportunity.", author: "Albert Einstein"),
        ]);
      }

      setState(() {
        _quotes = quotes;
        _isLoading = false;
      });

      if (_quotes.isNotEmpty) {
        _showRandomQuote();
      }
    } catch (e) {
      setState(() => _isLoading = false);
      print('Error loading quotes: $e');
    }
  }

  // Pick a new random quote
  void _showRandomQuote() {
    if (_quotes.isEmpty) return;

    final random = Random();
    int newIndex;

    do {
      newIndex = random.nextInt(_quotes.length);
    } while (_currentQuote != null &&
             _quotes.indexOf(_currentQuote!) == newIndex &&
             _quotes.length > 1);

    setState(() {
      _currentQuote = _quotes[newIndex];
    });

    print('Quotes length: ${_quotes.length}');
    print('Selected new quote index: $newIndex');
    print('Selected new quote text: ${_currentQuote!.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[200],
      appBar: AppBar(
        title: const Text("Random Quote Generator"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[200],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _quotes.isEmpty
              ? const Center(
                  child: Text(
                    "No quotes found. Please try again later.",
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_currentQuote != null)
                        QuoteCard(
                          key: ValueKey(_currentQuote!.text),
                          quote: _currentQuote!,
                        ),
                      const SizedBox(height: 30),
                      Container(
                        height: 50,
                        width: 54,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey
                        ),
                        child: IconButton(
                          onPressed: _showRandomQuote,
                          icon: const Icon(Icons.refresh, size: 30, color: Colors.white),
                          tooltip: 'Load New Quote',
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
