import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quote_app/cubits/quote_cubit/quote_cubit.dart';

class NewQuoteButton extends StatelessWidget {
  const NewQuoteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.all(10),
        minimumSize: Size(300, 50),
        backgroundColor: const Color.fromARGB(255, 232, 116, 108),
      ),
      onPressed: () {
        BlocProvider.of<QuoteCubit>(context).getQuote();
      },
      child: const Text(
        'New Quote',
        style: TextStyle(
          color: Color.fromARGB(255, 245, 214, 212),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
