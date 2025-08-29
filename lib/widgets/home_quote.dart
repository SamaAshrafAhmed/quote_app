import 'package:flutter/material.dart';
import 'package:quote_app/models/quote_model.dart';

class HomeQuote extends StatelessWidget {
  const HomeQuote({super.key, required this.quote});
  final QuoteModel quote;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 150.0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Text(
              quote.quote,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: const Color.fromARGB(255, 162, 56, 48),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              quote.author,
              style: TextStyle(color: const Color.fromARGB(255, 141, 94, 91)),
            ),
          ),
        ],
      ),
    );
  }
}
