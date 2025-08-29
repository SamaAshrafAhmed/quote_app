// BlocBuilder<QuoteCubit, QuoteState>(
//                     builder: (cubit, s) {
//                       if (s is QuoteInitialState) {
//                         return Center(
//                           child: Stack(
//                             children: [
//                               const Image(
//                                 image: AssetImage(
//                                   "assets/images/bg_circle_2.png",
//                                 ),
//                               ),
//                               Center(
//                                 child: Text(
//                                   'Press Button to Start',
//                                   textAlign: TextAlign.center,
//                                   style: TextStyle(
//                                     color: darkPink,
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       } else if (s is QuoteLoadingState) {
//                         return Center(
//                           child: SizedBox(
//                             height: 40,
//                             width: 40,
//                             child: CircularProgressIndicator(color: darkPink),
//                           ),
//                         );
//                       } else if (s is QuoteLoadedState) {
//                         return HomeQuote(quote: s.quote);
//                       } else if (s is QuoteFailure) {
//                         return Center(child: Text(s.errorMessage));
//                       } else {
//                         return const Center(
//                           child: Text('Opps Something went wrong'),
//                         );
//                       }
//                     },
//                   ),