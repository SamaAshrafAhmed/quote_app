import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quote_app/cubits/quote_cubit/quote_cubit.dart';
import 'package:quote_app/cubits/quote_cubit/quote_states.dart';
import 'package:quote_app/widgets/home_quote.dart';
import 'package:quote_app/widgets/new_quote_button.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    Color darkPink = Color.fromARGB(255, 232, 116, 108);

    BlocProvider.of<QuoteCubit>(context).getQuote();

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: darkPink,
        elevation: 4,
        shadowColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Today's Quote",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 245, 214, 212),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 2),
                SizedBox(
                  height: 500,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Stack(
                      children: [
                        Center(
                          child: const Image(
                            image: AssetImage("assets/images/bg_circle_2.png"),
                          ),
                        ),
                        BlocBuilder<QuoteCubit, QuoteState>(
                          builder: (cubit, s) {
                            if (s is QuoteInitialState) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 200.0),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    'Press Below Button to Start!',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: darkPink,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              );
                            } else if (s is QuoteLoadingState) {
                              return Center(
                                child: SizedBox(
                                  height: 40,
                                  width: 40,
                                  child: CircularProgressIndicator(
                                    color: darkPink,
                                  ),
                                ),
                              );
                            } else if (s is QuoteLoadedState) {
                              return HomeQuote(quote: s.quote);
                            } else if (s is QuoteFailure) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 200.0),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    s.errorMessage,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: darkPink,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              );
                            } else {
                              return const Center(
                                child: Text('Opps Something went wrong'),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(flex: 1),
                NewQuoteButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
