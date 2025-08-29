import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quote_app/cubits/quote_cubit/quote_states.dart';
import 'package:quote_app/models/quote_model.dart';
import 'package:quote_app/services/quote_service.dart';

class QuoteCubit extends Cubit<QuoteState> {
  QuoteCubit() : super(QuoteInitialState());

  getQuote() async {
    emit(QuoteLoadingState());
    try {
      QuoteModel quote = await QuoteService(Dio()).getQuote();
      emit(QuoteLoadedState(quote: quote));
    } catch (e) {
      emit(QuoteFailure(errorMessage: e.toString()));
    }
  }
}
