import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';

import '../../../repositories/transaction_repository.dart';
import 'transactions_event.dart';
import 'transactions_state.dart';

class TransactionsBloc extends Bloc<TransactionsEvent, TransactionsState> {
  TransactionRepository repository = TransactionRepository();

  TransactionsBloc() : super(TransactionsState().init()) {
    on<InitEvent>(_init);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<TransactionsState> emit) async {
    emit(state.clone(pageState: PageState.Loading));
    await getOrders(emit);
  }

  Future getOrders(Emitter<TransactionsState> emit) async {
    await repository.getTransactions(
        onSuccess: (data) {
          emit(state.clone(transactions: data,pageState: PageState.Success));
        },
        onError: (data){
          emit(
            state.clone(
              pageState: PageState.Error,
            ),
          );
        }
    );
  }
}
