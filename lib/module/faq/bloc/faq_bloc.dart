import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/repositories/support_repository.dart';

import 'faq_event.dart';
import 'faq_state.dart';

class FaqBloc extends Bloc<FaqEvent, FaqState> {
  SupportRepository repository = SupportRepository();

  FaqBloc() : super(FaqState().init()) {
    on<InitEvent>(_init);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<FaqState> emit) async {
    await repository.getFaqs(
        onSuccess: (data){
          emit(state.clone(faq: data));
        },
        onError: (data){
        }
    );
  }
}
