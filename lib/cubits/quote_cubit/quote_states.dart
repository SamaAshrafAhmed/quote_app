import 'package:quote_app/models/quote_model.dart';

class QuoteState {}

class QuoteInitialState extends QuoteState {}

class QuoteLoadedState extends QuoteState {
  final QuoteModel quote;

  QuoteLoadedState({required this.quote});
}

class QuoteLoadingState extends QuoteState {}

class QuoteFailure extends QuoteState {
  final String errorMessage;

  QuoteFailure({required this.errorMessage});
}
