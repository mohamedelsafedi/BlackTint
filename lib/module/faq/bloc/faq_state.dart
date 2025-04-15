import 'package:king_commerce/module/faq/data/faq.dart';

class FaqState {
  Faq? faq;


  FaqState({this.faq});

  FaqState init() {
    return FaqState();
  }

  FaqState clone({Faq? faq}) {
    return FaqState(
      faq: faq ?? this.faq
    );
  }
}
