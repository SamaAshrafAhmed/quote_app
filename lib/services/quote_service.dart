import 'package:dio/dio.dart';
import 'package:quote_app/models/quote_model.dart';

class QuoteService {
  final Dio dio;
  // final String apiKey = 'r7ICVHAX8Kq47Gf3tC9/3w==ac8jngdRdyaKw3nj';
  const QuoteService(this.dio);

  Future<QuoteModel> getQuote() async {
    try {
      final response = await dio.get('https://dummyjson.com/quotes/random');
      QuoteModel quote = QuoteModel.fromJson(response.data);
      return quote;
    } on DioException catch (e) {
      throw ('${e.message}');
    } catch (e) {
      throw ('OOPS! Somethig wrong happened!');
    }
  }
}
