import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/transactions/data/transactions.dart';

class TransactionsState {
  Transactions? transactions;
  PageState? pageState;


  TransactionsState({this.transactions, this.pageState = PageState.Loading});

  TransactionsState init() {
    return TransactionsState();
  }

  TransactionsState clone({Transactions? transactions,PageState? pageState}) {
    return TransactionsState(
        transactions: transactions ?? this.transactions,
        pageState: pageState ?? this.pageState
    );
  }
}
